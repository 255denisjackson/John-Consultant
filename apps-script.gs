// John Loan Consultant: saves each application to this Google Sheet
// and stores the car photo in Google Drive.
const SHEET_NAME = 'Leads';
const FOLDER_NAME = 'JJC Car Photos';

function doPost(e) {
  const d = JSON.parse(e.postData.contents);
  const ss = SpreadsheetApp.getActiveSpreadsheet();
  let sh = ss.getSheetByName(SHEET_NAME) || ss.insertSheet(SHEET_NAME);
  if (sh.getLastRow() === 0) {
    sh.appendRow(['Date','Name','Phone','NIDA','Loan type','Car','Registration','Area','Amount (TZS)','Car photo']);
    sh.getRange('C:D').setNumberFormat('@');
  }
  let link = '';
  if (d.photo) {
    const it = DriveApp.getFoldersByName(FOLDER_NAME);
    const folder = it.hasNext() ? it.next() : DriveApp.createFolder(FOLDER_NAME);
    const bytes = Utilities.base64Decode(d.photo.split(',')[1]);
    const name = (d.name || 'client') + '-' + Date.now() + '.jpg';
    const file = folder.createFile(Utilities.newBlob(bytes, 'image/jpeg', name));
    link = file.getUrl();
  }
  sh.appendRow([new Date(), d.name, d.phone, d.nida, d.loan, d.car, d.reg, d.area, d.amount, link]);
  return ContentService.createTextOutput('ok');
}
