library('basedosdados')
library('tidyverse')
library(bigrquery)

bq_auth()
bq_projects()


# query <- "
# SELECT
#   ano,
#   trimestre,
#   sigla_uf,
#   id_pessoa,
#   V501011 AS valor_bolsa_familia_peti_antigo,
#   V5002A2 AS valor_bolsa_familia_novo,
#   COALESCE(V5002A2, V501011) AS valor_bolsa_familia
# FROM `basedosdados.br_ibge_pnadc.rendimentos_outras_fontes`
# WHERE COALESCE(V5002A2, V501011) IS NOT NULL
# "

# tb <- bq_project_query(
#   x = "basedosdados-adam",
#   query = query
# )

# df <- bq_table_download(tb)

df %>% write_csv('data/df_bolsa_familia.csv')

df %>% head()

max(df$ano)

df %>%
  select(ano, valor_bolsa_familia) %>% 
  group_by(ano) %>%
  summarise(total_bolsa_familia = sum(valor_bolsa_familia)) %>%
  ggplot(aes(x = ano, y = total_bolsa_familia)) +
  geom_line() +
  geom_point() +
  labs(title = "Média do valor do Bolsa Família ao longo dos anos",
       x = "Ano",
       y = "Média do valor do Bolsa Família") +
  theme_minimal()



