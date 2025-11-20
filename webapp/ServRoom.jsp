<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="es">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Visor 3D - Habitación (Exterior / Interior)</title>

  <script type="module" src="https://unpkg.com/@google/model-viewer/dist/model-viewer.min.js"></script>

  <style>
    html, body { height: 100%; margin: 0; font-family: Arial, Helvetica, sans-serif; }
    .viewer-wrap { position: relative; height: 100vh; width: 100%; background: #111; display:flex; align-items:center; justify-content:center; }
    
    model-viewer { 
      width: 100%; 
      height: 100%; 
      background-color: #222; 

      /* --- ¡NUEVO! Estilos para la barra de progreso --- */
      /* Alto de la barra */
      --progress-bar-height: 4px;
      /* Color de fondo de la barra (la parte vacía) */
      --progress-bar-background: #555;
      /* Color principal de la barra (la parte llena) */
      --progress-bar-color: #03a9f4;
      /* Oculta la máscara por defecto, si la tuviera */
      --progress-mask: unset; 
    }

    /* --- ¡NUEVO! Estilos para el texto de carga --- */
    .loading-ui {
      position: absolute;
      top: 50%;
      left: 50%;
      transform: translate(-50%, -50%);
      color: white;
      font-size: 18px;
      font-weight: bold;
      z-index: 10;
      /* Evita que el texto capture clics */
      pointer-events: none; 
    }

    /* Panel de controles */
    .panel { position: absolute; z-index: 12; left: 12px; top: 12px; background: rgba(255,255,255,0.95); border-radius: 8px; padding: 10px; box-shadow: 0 6px 18px rgba(0,0,0,0.3); max-width: 250px; }
    .panel h3 { margin: 0 0 8px 0; font-size: 14px; }
    .panel label { display:block; font-size:13px; margin-top:6px; }
    .panel input[type=range] { width: 100%; }
    .panel select, .panel button { font-size:13px; padding:6px 8px; margin-top:6px; }
    .row { display:flex; gap:6px; align-items:center; }
    .panel input[type=text] { width: 100%; box-sizing: border-box; }

    .bottom-ui { position: absolute; z-index: 12; right: 12px; bottom: 12px; display:flex; gap:8px; }
    .bottom-ui button { padding: 10px 14px; border-radius: 6px; border: none; background: rgba(255,255,255,0.95); cursor:pointer; }
    
    model-viewer button[slot="ar-button"] {
      position: absolute;
      bottom: 12px;
      left: 12px;
      z-index: 13;
      padding: 10px 14px; 
      border-radius: 6px; 
      border: none; 
      background: #fff; 
      cursor:pointer;
      font-weight: bold;
      color: #000;
      box-shadow: 0 4px 12px rgba(0,0,0,0.2);
    }
  </style>
</head>
<body>

<div class="viewer-wrap">
  <model-viewer id="roomViewer"
                src="3D/exhibition_stand_012.glb"
                alt="Habitación 3D"
                exposure="1"
                shadow-intensity="0.8"
                camera-controls
                interaction-prompt="auto"
                autoplay
                
                reveal="auto" 
                
                ar
                ar-modes="webxr">
                
      <button slot="ar-button" id="vr-button">
          Entrar en VR
      </button>
      
      <div class="loading-ui" id="loadingText">Cargando... 0%</div>
      
  </model-viewer>

  <div class="panel">
    <h3>Controles de visualización</h3>
    <label>Exposure: <span id="expVal">1.0</span></label>
    <input id="exposure" type="range" min="0" max="3" step="0.05" value="1">
    <label>Environment-image:</label>
    <select id="envSelect">
      <option value="none">(ninguno)</option>
      <option value="neutral" selected>neutral</option>
      <option value="legacy">legacy</option>
      <option value="custom">ruta personalizada</option>
    </select>
    <input id="envPath" type="text" placeholder="/env/mi_hdr.hdr" style="width:220px; display:none; margin-top:6px;" />
    <label class="row"><input id="doubleToggle" type="checkbox"> Forzar doubleSided</label>
    <div style="margin-top:8px; display:flex; gap:8px;">
      <button id="btnExterior">Vista exterior</button>
      <button id="btnInterior">Ver interior</button>
    </div>
    <div style="margin-top:6px; font-size:12px; color:#333;">Nota: <em>doubleSided</em> es crucial para ver las paredes desde dentro.</div>
  </div>

  <div class="bottom-ui">
    <button id="resetView">Reset</button>
    <button id="fullscreenBtn">Fullscreen</button>
  </div>
</div>

<script>
  const mv = document.getElementById('roomViewer');
  // ¡NUEVO! Referencia al texto de carga
  const loadingText = document.getElementById('loadingText');
  
  const exp = document.getElementById('exposure');
  const expVal = document.getElementById('expVal');
  const envSelect = document.getElementById('envSelect');
  // ... (todas las demás referencias de botones) ...
  const doubleToggle = document.getElementById('doubleToggle');
  const btnExterior = document.getElementById('btnExterior');
  const btnInterior = document.getElementById('btnInterior');
  const resetView = document.getElementById('resetView');
  const fullscreenBtn = document.getElementById('fullscreenBtn');


  // --- ¡NUEVO! Evento de Progreso ---
  // Se dispara mientras el modelo se está descargando
  mv.addEventListener('progress', (event) => {
    // event.detail.totalProgress es un valor de 0 a 1
    const progress = event.detail.totalProgress;
    const percent = Math.round(progress * 100);
    loadingText.innerText = `Cargando... ${percent}%`;
    
    // Opcional: Ocultar el texto al 100% para que 'load' se encargue
    if (progress === 1) {
      loadingText.innerText = 'Modelo cargado, preparando escena...';
    }
  });


  // --- Evento 'load' (Ya lo tenías) ---
  // Se dispara cuando el modelo está 100% cargado Y listo para verse
  mv.addEventListener('load', () => {
    // ¡NUEVO! Ocultar el texto de carga
    loadingText.style.display = 'none';
    
    // Tu código original
    setExteriorCamera();
    applyEnvironment(envSelect.value);
    mv.exposure = parseFloat(exp.value);
    if (doubleToggle.checked) setDoubleSided(true);
  });
  
  // (El resto de tu código JavaScript va aquí: setExteriorCamera, 
  // setInteriorCamera, resetView, fullscreenBtn, controles de exposure,
  // environment y la función setDoubleSided... todo se mantiene igual)

  function setExteriorCamera() {
    mv.cameraOrbit = '120deg 65deg 3.5m';
    mv.cameraTarget = '0m 1.2m 0m';
    mv.minCameraOrbit = '-180deg 10deg 0.5m';
    mv.maxCameraOrbit = '180deg 120deg 10m';
    mv.removeAttribute('disable-zoom');
    mv.removeAttribute('disable-pan');
    if (doubleToggle.checked) {
      doubleToggle.checked = false;
      setDoubleSided(false);
    }
  }
  
  function setInteriorCamera() {
    mv.cameraOrbit = '0deg 75deg 0.8m';
    mv.cameraTarget = '0m 1.6m 0m';
    mv.minCameraOrbit = 'auto auto 0.1m';
    mv.maxCameraOrbit = 'auto auto 2m';
    mv.setAttribute('disable-zoom', '');
    mv.setAttribute('disable-pan', '');
    if (!doubleToggle.checked) {
      doubleToggle.checked = true;
      setTimeout(() => setDoubleSided(true), 0);
    }
  }

  btnExterior.addEventListener('click', () => { setExteriorCamera(); });
  btnInterior.addEventListener('click', () => { setInteriorCamera(); });

  resetView.addEventListener('click', () => {
    setExteriorCamera();
    mv.cameraOrbit = 'auto';
    mv.cameraTarget = 'auto';
    mv.exposure = 1;
    exp.value = 1; expVal.innerText = '1.0';
    envSelect.value = 'neutral';
    applyEnvironment('neutral');
    doubleToggle.checked = false;
    setDoubleSided(false);
  });

  fullscreenBtn.addEventListener('click', async () => {
    try { await mv.requestFullscreen(); } catch(e){ alert('El navegador bloqueó fullscreen.'); }
  });

  exp.addEventListener('input', () => {
    const v = parseFloat(exp.value);
    mv.exposure = v;
    expVal.innerText = v.toFixed(2);
  });

  envSelect.addEventListener('change', () => {
    if (envSelect.value === 'custom') {
      envPath.style.display = 'block';
    } else {
      envPath.style.display = 'none';
      applyEnvironment(envSelect.value);
    }
  });
  envPath.addEventListener('change', () => {
    applyEnvironment('custom');
  });

  function applyEnvironment(key) {
    if (key === 'none') {
      mv.removeAttribute('environment-image');
    } else if (key === 'neutral' || key === 'legacy') {
      mv.setAttribute('environment-image', key);
    } else if (key === 'custom') {
      const p = envPath.value.trim();
      if (p) mv.setAttribute('environment-image', p);
      else alert('Escribe la ruta relativa al archivo .hdr o .jpg (ej: /env/mi_hdr.hdr)');
    }
  }

  async function setDoubleSided(enabled) {
    try {
      const model = mv.model;
      if (!model) { return; }
      const hasThree = (window.THREE !== undefined);
      let changed = 0;

      if (model.scene && model.scene.traverse) {
        model.scene.traverse(node => {
          if (node.isMesh || node.type === 'Mesh' || node.material) {
            const mat = node.material;
            if (Array.isArray(mat)) {
              mat.forEach(m => {
                try {
                  if (hasThree) m.side = enabled ? window.THREE.DoubleSide : window.THREE.FrontSide;
                  else m.doubleSided = enabled;
                  if (m.needsUpdate !== undefined) m.needsUpdate = true;
                } catch(e){}
                changed++;
              });
            } else if (mat) {
              try {
                if (hasThree) mat.side = enabled ? window.THREE.DoubleSide : window.THREE.FrontSide;
                else m.doubleSided = enabled;
                if (mat.needsUpdate !== undefined) m.needsUpdate = true;
                changed++;
              } catch(e){}
            }
          }
        });
      }

      if (changed === 0 && model.materials) {
        for (const m of model.materials) {
          try {
            if (hasThree) m.side = enabled ? window.THREE.DoubleSide : window.THREE.FrontSide;
            else m.doubleSided = enabled;
            if (m.needsUpdate !== undefined) m.needsUpdate = true;
            changed++;
          } catch(e){}
        }
      }
      
      // Silenciamos la alerta de error, solo la dejamos en consola
      if (changed === 0) {
        console.warn('No se pudo forzar doubleSided. Revisa el modelo.');
      }
      
    } catch (err) {
      console.error('Error al modificar doubleSided:', err);
    }
  }

  doubleToggle.addEventListener('change', () => {
    setDoubleSided(doubleToggle.checked);
  });

</script>

</body>
</html>