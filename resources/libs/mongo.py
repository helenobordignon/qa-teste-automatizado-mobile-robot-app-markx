from robot.api.deco import keyword
from pymongo import MongoClient

client = MongoClient("mongodb+srv://helenobordignon:1234567890@cluster0.g8ukntd.mongodb.net/RobotFramework?retryWrites=true&w=majority&appName=Cluster0")

db = client['RobotFramework']


@keyword('Remover tarefa dao Banco de Dados')
def remove_tarefa_por_nome(nome_tarefa):
    """
    Remove a tarefa com o nome especificado do banco de dados.
    """
    collection = db['task']
    collection.delete_many({'text': nome_tarefa})
    print(f"Tarefa '{nome_tarefa}' removida com sucesso.")

