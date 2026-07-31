FROM mcr.microsoft.com/dotnet/sdk:10.0 AS build
WORKDIR /src

COPY ["ChatAppApi/ChatAppApi.slnx", "./"]
COPY ["ChatAppApi/ChatAppApi/ChatAppApi.csproj", "ChatAppApi/ChatAppApi/"]
RUN dotnet restore "ChatAppApi/ChatAppApi/ChatAppApi.csproj"

COPY ChatAppApi/ChatAppApi/ ChatAppApi/ChatAppApi/
RUN dotnet publish "ChatAppApi/ChatAppApi/ChatAppApi.csproj" -c Release -o /app/publish /p:UseAppHost=false

FROM mcr.microsoft.com/dotnet/aspnet:10.0 AS runtime
WORKDIR /app
EXPOSE 5001
ENV ASPNETCORE_URLS=http://+:5001
COPY --from=build /app/publish .
ENTRYPOINT ["dotnet", "ChatAppApi.dll"]
