# qual imagem eu quero rodar

FROM jupyter/scipy-notebook

# criar e definir o diretório de trabalho

WORKDIR /home/jovyan/work

# copiar todos os arquivos do projeto para dentro do container

COPY . /home/jovyan/work

# expor a porta para o jupyter notebook

EXPOSE 8888

# comando para iniciar e rodar o jupyter notebook

CMD ["jupyter", "notebook", "--ip=0.0.0.0", "--port=8888", "--no-browser", "--allow-root"]
