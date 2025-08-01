import puppeteer from 'puppeteer'

function exportPdf() {

  console.log('Puppeteer executable path:')
  console.log(puppeteer.executablePath())
  puppeteer.launch({
    executablePath: '/usr/bin/chromium-browser',
    headless: true,
    args: [
      '--no-sandbox',
      '--disable-setuid-sandbox',
      '--disable-gpu',
      '--disable-webgl',
      '--disable-dev-shm-usage',
      '--disable-software-rasterizer',
      '--disable-accelerated-2d-canvas',
      '--disable-gl-drawing-for-tests',
      '--mute-audio',
      '--headless=new'
    ]
  }).then(async browser => {
    const page = await browser.newPage()
    await page.setContent('<h1>Hello world!</h1>')
    await page.pdf({ path: 'out.pdf', format: 'A4' })
    await browser.close()
    console.log('Done.')
  }).catch(console.error)
}

exportPdf()
