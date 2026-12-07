class Stazione:
    def __init__(self, id, nome, localita):
        self.id = id
        self.nome = nome
        self.localita = localita

    def __str__(self):
        return self.nome

# creo la classe perchè ho visto che nel controller vuole che Stazione abbia degli oggetti,
# che richiama infatti con s.id o s.nome