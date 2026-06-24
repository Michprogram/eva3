import json
from pymongo import MongoClient

#Conexion a la base de datos
servidor = MongoClient("mongodb://localhost:27017")
db = servidor["Eva3"]
coleccion1 = ["invitados"]
coleccion2 = ["eventos"]

#Importar documentos JSON de invitados y eventos
#Invitados
if coleccion1.count_documents({}) == 0:
    with open("invitados.json", "r", encoding="utf-8") as archivo:
        datos_invitados = json.load(archivo)
    coleccion1.insert_many(datos_invitados)
    print("Datos importados desde invitados.json")
#Eventos
if coleccion2.count_documents({}) == 0:
    with open("eventos.json", "r", encoding="utf=8") as archivo:
        datos_eventos = json.load(archivo)
    coleccion2.insert_many(datos_eventos)
    print("Datos importados desde eventos.json")

#Mostrar los invitados
def mostrar_invitados():
    invitados = coleccion1.fin()
    for invitados in invitados:
        print(f"")



#Mostrar los eventos
def mostrar_eventos():
    eventos = coleccion2.find()
    for evento in eventos:
        print(f"Evento: [{evento['codigo']}] {evento['nombre']}")




#Buscar invitado por nombre parcial
def buscar_inv_parcial():



#Buscar correo por dominio de los invitados
def buscar_inv_dominio():



#Validacion de acceso por rut de invitados
def validar_acceso_rut():



#Top 3 eventos con mas invitados
def top3_eventos():

"""
[
  {
    "codigo": "EVT-2025-001",
    "nombre": "Evento 1 - Datos",
    "fecha": "2025-12-25T20:00:00Z",
    "lugar": "Auditorio B",
    "categoria": "charla",
    "invitados": [
      {
        "rut": "11.118.512-6",
        "estado": "confirmado",
        "checkin": false
      }, {},

      
        {
    "rut": "11.009.876-3",
    "nombre": "Camila Herrera",
    "correo": "camila.herrera@empresa.cl",
    "empresa": "EmpresaX",
    "estado": "bloqueado"
  },
"""



#Menú del programa
def validar_menu():
    opciones_validas = ["1","2","3","4","5","6","0"]
    if option not in opciones_validas:
        print("Su opción no es valida, ingrese una de las opciones del menú. ")
while True:
    option = input("Ingrese una opcion valida: ")
    validar_menu(option)

    print("---Menu---")
    print("Opcion 1: ")
    print("Opcion 2: ")
    print("Opcion 3: ")
    print("Opcion 4: ")
    print("Opcion 5: ")
    print("Opcion 6: ")
    print("Opcion 0: ")

    if option == "1":
        mostrar_invitados()
    if option == "2":
        mostrar_eventos()
    if option == "3":
        buscar_inv_parcial()
    if option == "4":
        buscar_inv_dominio()
    if option == "5":
        validar_acceso_rut()
    if option == "6":
        top3_eventos()
    if option == "0":
        print("Saliendo del programa de evaluación 3....")
        break


