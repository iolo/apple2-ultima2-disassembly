const toc = document.querySelector('nav')
const menu = document.querySelector('#menu')
const links = [...toc.querySelectorAll('a')]
const sections = [...document.querySelectorAll('section')]
const language = document.querySelector('#switch')
const alternate = language.getAttribute('href')
let trip = ''
function showMenu(open) {
  toc.classList.toggle('open', open)
  menu.setAttribute('aria-expanded', open)
}
menu.onclick = () => showMenu(!toc.classList.contains('open'))
document.addEventListener('click', e => {
  if (!menu.contains(e.target)) showMenu(false)
})
document.addEventListener('keydown', e => {
  if (e.key === 'Escape') showMenu(false)
})
let current
function track() {
  const index = Math.max(0, sections.findLastIndex(s => s.getBoundingClientRect().top <= 130))
  if (current !== index) {
    links[current]?.removeAttribute('aria-current')
    links[index].setAttribute('aria-current','location')
    current = index
  }
  language.href = alternate + trip + (scrollY < 80 ? '' : links[index].hash)
}
addEventListener('scroll', track, {passive:true})
addEventListener('resize', track)
track()

const dialog = document.querySelector('dialog')
const input = dialog.querySelector('input')
const results = dialog.querySelector('#results')
const entries = [...document.querySelectorAll('section h2, section h3, section > p, dl div, tbody tr, details, .gallery a')]
entries.forEach((el,i) => el.id ||= 'entry-' + i)
function search() {
  const term = input.value.trim().toLowerCase()
  results.replaceChildren()
  const hits = term ? entries.filter(el => el.innerText.toLowerCase().includes(term)) : sections
  for (const item of hits) {
    const link = document.createElement('a')
    const section = item.closest('section')
    link.href = '#' + (item.matches('h2') ? section.id : item.id)
    link.textContent = section.querySelector('h2').textContent
    if (term && !item.matches('h2')) {
      const detail = document.createElement('small')
      const s = item.innerText.replace(/\s+/g,' ')
      const start = Math.max(0, s.toLowerCase().indexOf(term)-40)
      detail.textContent = (start ? '…' : '') + s.slice(start,start+140) + (s.length>start+140?'…':'')
      link.append(detail)
    }
    link.onclick = () => {
      if (item.matches('details')) item.open = true
      dialog.close()
    }
    results.append(link)
  }
  if (!hits.length) {
    const p = document.createElement('p')
    p.textContent = document.documentElement.lang === 'ko' ? '검색 결과가 없습니다.' : 'No matches found.'
    results.append(p)
  }
  dialog.scrollTop = 0
}
document.querySelector('#find').onclick = () => {
  search()
  dialog.showModal()
  input.focus()
  input.select()
}
input.oninput = search
dialog.onclick = e => {
  if (e.target === dialog) dialog.close()
}
input.addEventListener('keydown', event => {
  if (event.key === 'Enter' && !event.isComposing) {
    event.preventDefault()
    results.querySelector('a')?.click()
  }
})

// Only a hovering pointer previews the scan. Taps and keyboard activation
// toggle the same persistent state without relying on simulated hover.
for (const frame of document.querySelectorAll('.compare')) {
  frame.addEventListener('pointerenter', event => {
    if (event.pointerType === 'mouse') frame.classList.add('preview')
  })
  frame.addEventListener('pointerleave', () => frame.classList.remove('preview'))
  frame.addEventListener('click', () => {
    frame.classList.remove('preview')
    frame.setAttribute('aria-pressed', frame.getAttribute('aria-pressed') !== 'true')
  })
}
// Time doors in AP.00 through AP.40, four x/y pairs per era.
const gates = [
  [29, 56, 31, 56, 33, 56, 35, 56],
  [34, 8, 47, 28, 36, 56, 20, 37],
  [16, 16, 48, 24, 42, 24, 19, 52],
  [56, 52, 28, 12, 33, 23, 20, 52],
  [18, 23, 50, 34, 52, 24, 8, 11]
]
const eraControls = [...document.querySelectorAll('.atlas select')]
const route = document.querySelector('#route')
function showCrossing() {
  const [from,to] = eraControls.map(control => control.selectedIndex)
  trip = from === 2 && to === 3 ? '' : '?trip=' + from + to
  track()
  // Gate slot skips the departure era. Arrival uses that same slot.
  const slot = to < from ? to : to-1
  const landingExit = slot < to ? slot : slot+1
  for (const control of eraControls) {
    const era = control.selectedIndex
    const panel = control.closest('.atlas > div')
    const [x,y] = gates[era].slice(2*slot)
    panel.querySelector('img').src = 'assets/era-'+era+'.svg'
    const marker = panel.querySelector('i')
    marker.style.left = (x+.5)/64*100+'%'
    marker.style.top = (y+.5)/64*100+'%'
    panel.querySelector('output').value = '('+x+', '+y+')'
  }
  const next = eraControls[0].options[landingExit].textContent
  const ko = document.documentElement.lang === 'ko'
  route.textContent = landingExit === from
    ? (ko ? '도착한 문으로 되돌아갈 수 있다.' : 'This door takes you back to your starting era.')
    : (ko ? '도착한 문으로 다시 들어가면 다음 시대로 이어진다 → ' : 'Step back through the arrival door and you will reach ') + next + '.'
}
const savedTrip = new URLSearchParams(location.search).get('trip')
if (/^[0-4]{2}$/.test(savedTrip) && savedTrip[0] !== savedTrip[1]) {
  eraControls.forEach((control,i) => control.selectedIndex = Number(savedTrip[i]))
}
for (const control of eraControls) {
  control.dataset.previous = control.selectedIndex
  control.addEventListener('change', () => {
    const other = eraControls.find(el => el !== control)
    if (other.selectedIndex === control.selectedIndex) other.selectedIndex = Number(control.dataset.previous)
    for (const el of eraControls) el.dataset.previous = el.selectedIndex
    showCrossing()
  })
}
showCrossing()
