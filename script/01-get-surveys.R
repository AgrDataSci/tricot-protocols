library(ClimMobTools)
library(tidyverse)
apiKey = Sys.getenv("CLIMMOB_API_KEY")
user = "bioversity"

sops = getProjectsCM(apiKey, server = "1000farms")

surveys = data.frame()

for(i in seq_along(sops$project_id)){

  s = getSurvey(apiKey,
            project = sops$project_code[i],
            userowner = sops$user_owner[i],
            server = "1000FARMS",
            language = "en")
  
  s$project_name = sops$project_name[i]
  
  s$project_code = sops$project_code[i]
  
  index = c(1, union(ncol(s), 2:ncol(s)))
  
  s = s[index]
  
  surveys = rbind(surveys, s)
    
}


write_csv(surveys, 'data/surveys-sops-1000farms.csv')

write_csv(sops, 'data/sops-1000farms.csv')














