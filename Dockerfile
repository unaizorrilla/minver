FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src
ARG VERSION=0.0.0-local

COPY SampleVersioning.csproj Directory.Build.props ./
RUN dotnet restore SampleVersioning.csproj

COPY . .
# Sin .git en el contexto, MinVer no puede calcular: se le pasa la versión ya calculada
RUN dotnet publish SampleVersioning.csproj -c Release -o /app --no-restore \
    -p:MinVerVersionOverride=$VERSION

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS final
WORKDIR /app
COPY --from=build /app .
EXPOSE 8080
ENTRYPOINT ["dotnet", "SampleVersioning.dll"]
