import networkx as nx
from database.dao import DAO


class Model:
    def __init__(self):
        self.G = nx.Graph()

    def build_graph(self, year: int):
        """
        Costruisce il grafo (self.G) delle stazioni considerando solo le tratte
        con campo `anno` <= year passato come argomento.
        Quindi il grafo avrà solo i nodi che appartengono almeno ad una tratta, non tutti quelli disponibili.
        :param year: anno limite fino al quale selezionare le tratte da includere.
        """
        # TODO
        self.G.clear()  # svuota il grafo

        dao = DAO()
        stazioni = dao.get_stazione()
        tratte = dao.get_tratta(year)

        # creo un dizionario per associare ogni ID al relativo oggetto Stazione
        stazioni_dict = {}
        for s in stazioni:
            stazioni_dict[s.id] = s

        for t in tratte:    # oggiungo gli archi tra le stazioni collegate
            stazione1 = stazioni_dict[t.id_stazione1]
            stazione2 = stazioni_dict[t.id_stazione2]

            self.G.add_edge(stazione1, stazione2)

    def get_nodes(self):
        """
        Restituisce la lista delle stazioni presenti nel grafo.
        :return: lista delle stazioni presenti nel grafo.
        """
        # TODO

        return list(self.G.nodes())  # ATTENTO: chiede lista dei nodi!!!

    def get_num_neighbors(self, node):
        """
        Restituisce il grado (numero di vicini diretti) del nodo stazione.
        :param node: una stazione (cioè un nodo del grafo)
        :return: numero di vicini diretti del nodo indicato
        """
        # TODO

        return self.G.degree[node]

    def get_num_connected_components(self):
        """
        Restituisce il numero di componenti connesse del grafo.
        :return: numero di componenti connesse
        """
        # TODO

        componenti = nx.connected_components(self.G) # individuo componenti connesse
        return len(list(componenti))

    def get_reachable(self, start):
        """
        Deve eseguire almeno 2 delle 3 tecniche indicate nella traccia:
        * Metodi NetworkX: `dfs_tree()`, `bfs_tree()`
        * Algoritmo ricorsivo DFS
        * Algoritmo iterativo
        per ottenere l'elenco di stazioni raggiungibili da `start` e deve restituire uno degli elenchi calcolati.
        :param start: nodo di partenza, da non considerare nell'elenco da restituire.

        ESEMPIO
        a = self.get_reachable_bfs_tree(start)
        b = self.get_reachable_iterative(start)
        b = self.get_reachable_recursive(start)

        return a
        """

        # TODO

        a = list(nx.bfs_tree(self.G, start).nodes())     # visita in ampiezza
        b = list(nx.dfs_tree(self.G, start).nodes())     # visita in profondità

        # escludo il nodo di partenza
        a.remove(start)
        b.remove(start)

        return a
