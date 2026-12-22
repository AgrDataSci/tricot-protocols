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

# The account's question library, so the build knows which question ids
# exist on this server. Ids from trials on other ClimMob servers that are not
# here become new questions, which script/02-sync-templates.R creates
source("script/helper/helper-04-climmob-api.R")
lib = read_library(cm_client(apiKey, "1000farms", dry_run = TRUE))
lib = lib[order(as.integer(lib$question_id)),
          c("question_id", "question_code", "question_name", "question_dtype", "user_name")]
write_csv(lib, "data/library-1000farms.csv")

