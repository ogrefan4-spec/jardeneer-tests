import openpyxl

wb = openpyxl.load_workbook(r"C:\Users\Formation\Desktop\robotFramework\Jardeneer\JadeneerUser.xlsx")
ws = wb["Feuil1"]

for cell in ws[1]:
    print(repr(cell.value))