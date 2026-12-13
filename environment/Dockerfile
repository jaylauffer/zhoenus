# Unreal Engine 5.9.0 (Epic's prebuilt Linux engine, released 2026-12-10, with the Wasm platform) for the web build, the models' rollouts and the judges. The engine image is OS-less (/opt/unreal and /opt/emsdk only) and kept in the server's registry; its layers are reused as they are, and the operating system goes on top as one layer, so no game copies the engine's 60 GB into a layer of its own.
FROM ubuntu:24.04 AS os
RUN apt-get update && apt-get install -y --no-install-recommends ca-certificates curl git python3 util-linux \
      libnss3 libnspr4 libpango-1.0-0 libcairo2 libgbm1 libatspi2.0-0t64 libatk-bridge2.0-0t64 libatk1.0-0t64 libasound2t64 \
      libxrandr2 libxfixes3 libxdamage1 libxcomposite1 libxcursor1 libxinerama1 libxi6 libxss1 libxtst6 libsm6 libice6 libxkbcommon0 \
 && rm -rf /var/lib/apt/lists/* \
 && useradd -m -s /bin/bash ue \
 && install -d "/usr/share/Unreal Engine/UnrealBuildTool" \
 && printf '%s\n' '<?xml version="1.0" encoding="utf-8" ?>' '<Configuration xmlns="https://www.unrealengine.com/BuildConfiguration">' '  <BuildConfiguration>' '    <bAllowUBAExecutor>false</bAllowUBAExecutor>' '  </BuildConfiguration>' '</Configuration>' > "/usr/share/Unreal Engine/UnrealBuildTool/BuildConfiguration.xml"

# Zhoenus's own additions to the template, kept in the os stage: a virtual display, so the agent judges can run and render the game and keep screenshots, and Blender, headless, for the game's 3D models (models and judges drive it with `blender -b --python`).
ARG BLENDER_VERSION=5.2.2
RUN apt-get update && apt-get install -y --no-install-recommends xvfb xauth libgl1-mesa-dri python3-pil \
      xz-utils libxxf86vm1 libxrender1 libgl1 \
 && rm -rf /var/lib/apt/lists/* \
 && curl -fsSL "https://download.blender.org/release/Blender${BLENDER_VERSION%.*}/blender-${BLENDER_VERSION}-linux-x64.tar.xz" | tar -xJ -C /opt \
 && mv "/opt/blender-${BLENDER_VERSION}-linux-x64" /opt/blender && ln -s /opt/blender/blender /usr/local/bin/blender \
 && blender -b --version

FROM 10.20.0.2:5000/unreal-engine:5.9.0-epic
COPY --from=os / /
ENV PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin UE_ROOT=/opt/unreal WASM_EMSDK_ROOT=/opt/emsdk
# The engine's folders its tools write to belong to the build user: the image ships root's files in them (an empty AutomationTool/Saved/Lore.log among them), which the cook cannot open, so Epic's LoreCore plugin fails its check and the cook counts it as an error.
RUN chown -R ue:ue /opt/unreal/Epic /opt/unreal/Engine/Programs/AutomationTool/Saved /opt/unreal/Engine/Intermediate/Build/BuildCookRun
