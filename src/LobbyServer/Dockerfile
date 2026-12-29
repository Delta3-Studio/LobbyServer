FROM mcr.microsoft.com/dotnet/sdk:10.0-alpine AS build
# .git is not in the build context, so the version comes from outside
ARG VERSION=""
# build application
COPY ./ /build
WORKDIR /build
RUN dotnet publish \
    --configuration Release \
    --output /app \
    --runtime linux-musl-x64 \
    /p:PublishSingleFile=true \
    /p:MinVerVersionOverride="$VERSION"

# final stage/image
FROM mcr.microsoft.com/dotnet/runtime-deps:10.0-alpine-amd64 AS final
EXPOSE 8888
EXPOSE 9999
WORKDIR /app
COPY --from=build /app .
ENTRYPOINT ["./LobbyServer"]
