# kopiera exekverbara filer in i vår image

# köra vår exekverbara fil i vår container

# FROM mcr.microsoft.com/dotnet/sdk:10.0

# WORKDIR /app

# COPY ./bin/Debug/net10.0/ .

# CMD ["dotnet", "dso25-docker-intro.dll"]

#---------------------------------------------

# Stage 1 - bygg programmet

#skapa miljö att göra den in - döp den till build

FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build

# skapa en mapp 

WORKDIR /src

# kopiera in projektfilen - csproj-fil (installera alla beroenden som finns i den) * oavsett vad den heter

COPY *.csproj ./

#kör sedan för att installera beroenden

RUN dotnet restore

# nästa steg, kopiera resten av koden och bygg appen, från där jag är till där jag är - source mapp
COPY . ./ 
#bygg en release version och lägg i en ny mapp
RUN dotnet publish -c Release -o /app/publish

# Stage 2 - Runtime-miljö , dvs den miljö som programmet körs i - den container vi ska behålla
#skapa ny miljö med annat namn
FROM mcr.microsoft.com/dotnet/sdk:10.0 AS final
WORKDIR /app
#kopiera de exekverbara filerna - ej från vår dator - de filer som skapdes när man körde stage 1 (build). Från build mappen till där vi är just nu (.)
COPY --from=build /app/publish .

ENTRYPOINT [ "dotnet","dso25-docker-intro.dll" ]