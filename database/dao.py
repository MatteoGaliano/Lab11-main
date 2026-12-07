from database.DB_connect import DBConnect
from model.stazione import Stazione
from model.tratta import Tratta

class DAO:
    """
        Implementare tutte le funzioni necessarie a interrogare il database.
        """
    # TODO

    def get_stazione(self):
        cnx = DBConnect.get_connection()
        result = []
        if cnx is None:
            print("❌ Errore di connessione al database.")
            return None

        cursor = cnx.cursor(dictionary=True)   # ricorda, sto facendo dizionari
        query = """ SELECT id, nome, localita
                    FROM stazione"""
        try:
            cursor.execute(query)
            for row in cursor:
                stazione = Stazione(
                    id=row["id"],
                    nome=row["nome"],
                    localita = row["localita"]
                )
                result.append(stazione)

        except Exception as e:
            print(f"Errore durante la query get_stazione: {e}")
            result = None
        finally:
            cursor.close()
            cnx.close()

        return result

    def get_tratta(self,year): #RICORDA DEVE RICEVERE ANCHE YEAR
        cnx = DBConnect.get_connection()
        result = []
        if cnx is None:
            print("❌ Errore di connessione al database.")
            return None

        cursor = cnx.cursor(dictionary=True)
        query = """ SELECT id_stazione1,id_stazione2, anno
                    FROM tratta
                    WHERE ANNO <= %s"""
                    # seleziono tutte le tratte con anno minore o uguale a quello scelto dall'utente
        try:
            cursor.execute(query,(year,)) #RICORDA: serve perchè si aspetta una tupla e %s va sostituito con year
            for row in cursor:
                tratta = Tratta(
                    id_stazione1=row["id_stazione1"],
                    id_stazione2=row["id_stazione2"],
                    anno = row["anno"]
                )
                result.append(tratta)

        except Exception as e:
            print(f"Errore durante la query get_tratta: {e}")
            result = None
        finally:
            cursor.close()
            cnx.close()

        return result



