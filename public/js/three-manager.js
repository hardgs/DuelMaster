// ============================================
// Three.js Manager - 3D Card Rendering & Duel Field
// Optimized for performance using techniques from:
// - Three.js performance bottlenecks & high-resolution optimization
// - Building efficient Three.js scenes
// ============================================

console.log('three-manager.js module executing...');

class ThreeManager {
  constructor(app) {
    this.app = app;
    this.renderer = null;
    this.scene = null;
    this.camera = null;
    this.composer = null;
    this.cardMeshes = new Map(); // instanceId -> mesh
    this.fieldZones = new Map(); // zoneId -> zone mesh
    this.particles = [];
    this.animations = [];
    this.clock = window.THREE ? new THREE.Clock() : null;
    this.enabled = !!window.THREE;
    this.quality = 'high'; // 'low', 'medium', 'high'
    
    // Performance settings
    this.maxCards = 200;
    this.frustumCulled = true;
    this.useInstancing = false;
    
    // Card dimensions (matching CSS)
    this.cardWidth = 1.6;
    this.cardHeight = 2.28;
    this.cardThickness = 0.02;
    
    // Field layout
    this.fieldLayout = {
      player: {
        monsterZones: [],
        spellTrapZones: [],
        fieldZone: null,
        extraMonsterZones: [],
        graveyard: null,
        banished: null,
        deck: null,
        extraDeck: null,
        hand: [],
      },
      opponent: {
        monsterZones: [],
        spellTrapZones: [],
        fieldZone: null,
        extraMonsterZones: [],
        graveyard: null,
        banished: null,
        deck: null,
        extraDeck: null,
        hand: [],
      }
    };
    
    // Animation mixer for skeletal animations
    this.mixer = null;
    this.clips = new Map();
  }
  
  async init(container) {
    if (!this.enabled) return;
    
    this.container = container;
    
    // Create renderer with optimal settings
    this.renderer = new THREE.WebGLRenderer({
      antialias: this.quality !== 'low',
      alpha: true,
      preserveDrawingBuffer: false,
      powerPreference: 'high-performance',
      failIfMajorPerformanceCaveat: false,
    });
    
    this.renderer.setSize(container.clientWidth, container.clientHeight);
    this.renderer.setPixelRatio(Math.min(window.devicePixelRatio, this.quality === 'high' ? 1.5 : 1));
    this.renderer.shadowMap.enabled = this.quality === 'high';
    this.renderer.shadowMap.type = THREE.PCFSoftShadowMap;
    this.renderer.toneMapping = THREE.ACESFilmicToneMapping;
    this.renderer.toneMappingExposure = 1.0;
    this.renderer.outputColorSpace = THREE.SRGBColorSpace;
    
    // Optimize: disable auto-clear for post-processing
    this.renderer.autoClear = true;
    
    container.appendChild(this.renderer.domElement);
    
    // Create scene
    this.scene = new THREE.Scene();
    this.scene.background = new THREE.Color(0x0d0d1a);
    
    // Create camera - orthographic for card game
    const aspect = container.clientWidth / container.clientHeight;
    const frustumSize = 20;
    this.camera = new THREE.OrthographicCamera(
      frustumSize * aspect / -2,
      frustumSize * aspect / 2,
      frustumSize / 2,
      frustumSize / -2,
      0.1,
      1000
    );
    this.camera.position.set(0, 15, 30);
    this.camera.lookAt(0, 0, 0);
    
    // Create animation mixer
    this.mixer = new THREE.AnimationMixer(this.scene);
    
    // Setup lighting
    this.setupLighting();
    
    // Create field
    this.createField();
    
    // Setup post-processing (optional for high quality)
    if (this.quality === 'high') {
      this.setupPostProcessing();
    }
    
    // Handle resize
    window.addEventListener('resize', () => this.onResize());
    
    // Start render loop
    this.animate();
    
    console.log('ThreeManager initialized');
  }
  
  setupLighting() {
    // Ambient light for base illumination
    const ambient = new THREE.AmbientLight(0xffffff, 0.6);
    this.scene.add(ambient);
    
    // Main directional light (sun-like)
    const mainLight = new THREE.DirectionalLight(0xffffee, 1.2);
    mainLight.position.set(10, 20, 15);
    mainLight.castShadow = this.quality === 'high';
    
    if (mainLight.castShadow) {
      mainLight.shadow.mapSize.width = 2048;
      mainLight.shadow.mapSize.height = 2048;
      mainLight.shadow.camera.near = 0.5;
      mainLight.shadow.camera.far = 50;
      mainLight.shadow.camera.left = -20;
      mainLight.shadow.camera.right = 20;
      mainLight.shadow.camera.top = 20;
      mainLight.shadow.camera.bottom = -20;
      mainLight.shadow.bias = -0.001;
      mainLight.shadow.normalBias = 0.02;
    }
    this.scene.add(mainLight);
    
    // Fill light
    const fillLight = new THREE.DirectionalLight(0x88aaff, 0.4);
    fillLight.position.set(-10, 10, -10);
    this.scene.add(fillLight);
    
    // Rim light for card edges
    const rimLight = new THREE.DirectionalLight(0xffd700, 0.3);
    rimLight.position.set(0, -10, -20);
    this.scene.add(rimLight);
    
    // Point lights for zones (subtle glow)
    this.createZoneLights();
  }
  
  createZoneLights() {
    // Subtle point lights at each zone for hover effects
    const zonePositions = [
      // Player monster zones
      [-6, 0.5, -8], [-3, 0.5, -8], [0, 0.5, -8], [3, 0.5, -8], [6, 0.5, -8],
      // Player spell/trap zones
      [-6, 0.5, -5.5], [-3, 0.5, -5.5], [0, 0.5, -5.5], [3, 0.5, -5.5], [6, 0.5, -5.5],
      // Opponent monster zones
      [-6, 0.5, 8], [-3, 0.5, 8], [0, 0.5, 8], [3, 0.5, 8], [6, 0.5, 8],
      // Opponent spell/trap zones
      [-6, 0.5, 5.5], [-3, 0.5, 5.5], [0, 0.5, 5.5], [3, 0.5, 5.5], [6, 0.5, 5.5],
    ];
    
    this.zoneLights = zonePositions.map((pos, i) => {
      const light = new THREE.PointLight(0xffd700, 0, 2, 2);
      light.position.set(pos[0], pos[1], pos[2]);
      light.visible = false;
      this.scene.add(light);
      return light;
    });
  }
  
  createField() {
    // Field background plane
    const fieldGeometry = new THREE.PlaneGeometry(40, 30);
    const fieldMaterial = new THREE.MeshStandardMaterial({
      color: 0x1a1a2e,
      roughness: 0.8,
      metalness: 0.1,
    });
    const fieldPlane = new THREE.Mesh(fieldGeometry, fieldMaterial);
    fieldPlane.rotation.x = -Math.PI / 2;
    fieldPlane.position.y = -0.01;
    fieldPlane.receiveShadow = true;
    this.scene.add(fieldPlane);
    
    // Field border glow
    const borderGeometry = new THREE.PlaneGeometry(42, 32);
    const borderMaterial = new THREE.MeshBasicMaterial({
      color: 0xffd700,
      transparent: true,
      opacity: 0.1,
      side: THREE.DoubleSide,
    });
    const border = new THREE.Mesh(borderGeometry, borderMaterial);
    border.rotation.x = -Math.PI / 2;
    border.position.y = 0;
    this.scene.add(border);
    
    // Create zone markers
    this.createZoneMarkers();
    
    // Player areas
    this.createPlayerArea('player', -1);
    this.createPlayerArea('opponent', 1);
  }
  
  createZoneMarkers() {
    const markerGeometry = new THREE.RingGeometry(this.cardWidth * 0.6, this.cardWidth * 0.65, 32);
    const markerMaterial = new THREE.MeshBasicMaterial({
      color: 0xffd700,
      transparent: true,
      opacity: 0.2,
      side: THREE.DoubleSide,
    });
    
    const positions = [
      // Player monster zones (5)
      ...[ -6, -3, 0, 3, 6 ].map(x => [x, -8]),
      // Player spell/trap zones (5)
      ...[ -6, -3, 0, 3, 6 ].map(x => [x, -5.5]),
      // Player field zone
      [0, -4],
      // Player extra monster zones (2)
      [-8.5, -8], [8.5, -8],
      // Opponent monster zones (5)
      ...[ -6, -3, 0, 3, 6 ].map(x => [x, 8]),
      // Opponent spell/trap zones (5)
      ...[ -6, -3, 0, 3, 6 ].map(x => [x, 5.5]),
      // Opponent field zone
      [0, 4],
      // Opponent extra monster zones (2)
      [-8.5, 8], [8.5, 8],
    ];
    
    positions.forEach((pos, i) => {
      const marker = new THREE.Mesh(markerGeometry, markerMaterial.clone());
      marker.rotation.x = -Math.PI / 2;
      marker.position.set(pos[0], 0.001, pos[1]);
      marker.userData = { zoneIndex: i, type: 'zone' };
      this.scene.add(marker);
      this.fieldZones.set(`zone_${i}`, marker);
    });
    
    // Store zone positions for card placement
    this.zonePositions = positions;
  }
  
  createPlayerArea(side, direction) {
    const z = direction * -12;
    
    // Graveyard
    const gyGeometry = new THREE.BoxGeometry(this.cardWidth, this.cardThickness, this.cardHeight);
    const gyMaterial = new THREE.MeshStandardMaterial({
      color: 0x2a1a1a,
      roughness: 0.7,
      metalness: 0.1,
      transparent: true,
      opacity: 0.8,
    });
    const gy = new THREE.Mesh(gyGeometry, gyMaterial);
    gy.position.set(direction * 10, this.cardThickness / 2, z);
    gy.castShadow = true;
    gy.receiveShadow = true;
    gy.userData = { zone: `${side}_gy`, side };
    this.scene.add(gy);
    this.fieldZones.set(`${side}_gy`, gy);
    
    // Banished
    const bz = new THREE.Mesh(gyGeometry, gyMaterial.clone());
    bz.material.color.set(0x3a1a3a);
    bz.position.set(direction * 10, this.cardThickness / 2, z + direction * 2.5);
    bz.castShadow = true;
    bz.receiveShadow = true;
    bz.userData = { zone: `${side}_bz`, side };
    this.scene.add(bz);
    this.fieldZones.set(`${side}_bz`, bz);
    
    // Deck
    const deck = new THREE.Mesh(gyGeometry, gyMaterial.clone());
    deck.material.color.set(0x1a2a3a);
    deck.position.set(direction * 10, this.cardThickness / 2, z - direction * 2.5);
    deck.castShadow = true;
    deck.receiveShadow = true;
    deck.userData = { zone: `${side}_deck`, side };
    this.scene.add(deck);
    this.fieldZones.set(`${side}_deck`, deck);
    
    // Extra Deck
    const ed = new THREE.Mesh(gyGeometry, gyMaterial.clone());
    ed.material.color.set(0x3a2a1a);
    ed.position.set(direction * 10, this.cardThickness / 2, z + direction * 5);
    ed.castShadow = true;
    ed.receiveShadow = true;
    ed.userData = { zone: `${side}_ed`, side };
    this.scene.add(ed);
    this.fieldZones.set(`${side}_ed`, ed);
  }
  
  setupPostProcessing() {
    // Only for high quality - using EffectComposer
    // This would require importing post-processing shaders
    // Skipped for now to keep bundle size down
  }
  
  // ============================================
  // CARD MESH CREATION
  // ============================================
  
  createCardMesh(cardData, instanceId, options = {}) {
    const { faceUp = true, inDefense = false, owner = 'player' } = options;
    
    // Card geometry - thin box
    const geometry = new THREE.BoxGeometry(
      this.cardWidth,
      this.cardThickness,
      this.cardHeight
    );
    
    // Create materials for each face
    const materials = this.createCardMaterials(cardData, faceUp);
    
    const mesh = new THREE.Mesh(geometry, materials);
    mesh.castShadow = true;
    mesh.receiveShadow = true;
    mesh.userData = {
      instanceId,
      cardId: cardData.id,
      cardData,
      faceUp,
      inDefense,
      owner,
      originalScale: new THREE.Vector3(1, 1, 1),
    };
    
    // Set initial rotation for defense position
    if (inDefense) {
      mesh.rotation.x = Math.PI / 2;
    }
    
    // Store reference
    this.cardMeshes.set(instanceId, mesh);
    
    return mesh;
  }
  
  createCardMaterials(cardData, faceUp) {
    const cardImageUrl = this.getCardImageUrl(cardData);
    const backImageUrl = '/assets/cards/back.png?v=2';
    
    // Load textures
    const loader = new THREE.TextureLoader();
    loader.setCrossOrigin('anonymous');
    
    const faceTexture = faceUp ? loader.load(cardImageUrl) : loader.load(backImageUrl);
    const backTexture = loader.load(backImageUrl);
    
    // Configure textures for performance
    [faceTexture, backTexture].forEach(tex => {
      tex.colorSpace = THREE.SRGBColorSpace;
      tex.minFilter = THREE.LinearMipmapLinearFilter;
      tex.magFilter = THREE.LinearFilter;
      tex.generateMipmaps = true;
      tex.anisotropy = this.renderer.capabilities.getMaxAnisotropy();
    });
    
    // Card frame/border color based on type
    const typeColor = this.getTypeColor(cardData.type);
    const frameColor = new THREE.Color(typeColor);
    
    // Materials for 6 faces: +X, -X, +Y, -Y, +Z, -Z
    const frameMaterial = new THREE.MeshStandardMaterial({
      color: frameColor,
      roughness: 0.3,
      metalness: 0.7,
    });
    
    const faceMaterial = new THREE.MeshStandardMaterial({
      map: faceTexture,
      roughness: 0.7,
      metalness: 0.1,
      transparent: true,
      alphaTest: 0.1,
    });
    
    const backMaterial = new THREE.MeshStandardMaterial({
      map: backTexture,
      roughness: 0.7,
      metalness: 0.1,
    });
    
    // Edge material (thin sides)
    const edgeMaterial = new THREE.MeshStandardMaterial({
      color: 0x1a1a1a,
      roughness: 0.9,
      metalness: 0.1,
    });
    
    // Order: +X (right), -X (left), +Y (top), -Y (bottom), +Z (front), -Z (back)
    return [
      edgeMaterial,    // right edge
      edgeMaterial,    // left edge
      edgeMaterial,    // top edge
      edgeMaterial,    // bottom edge
      faceMaterial,    // front face
      backMaterial,    // back face
    ];
  }
  
  getCardImageUrl(cardData) {
    if (!cardData) return '/assets/cards/back.png?v=2';
    return cardData.image_url || cardData.image_url_small || '/assets/cards/back.png?v=2';
  }
  
  getTypeColor(type) {
    const colors = {
      'Monster': 0xfde68a,
      'Spell Card': 0x93c5fd,
      'Trap Card': 0xfca5a5,
      'Fusion Monster': 0xc084fc,
      'Ritual Monster': 0xf472b6,
      'Synchro Monster': 0xfff176,
      'XYZ Monster': 0x78716c,
      'Link Monster': 0x22d3ee,
      'Pendulum Monster': 0xfde68a,
    };
    return colors[type] || 0x888888;
  }
  
  // ============================================
  // CARD ANIMATIONS
  // ============================================
  
  animateCardToZone(instanceId, zoneId, options = {}) {
    const mesh = this.cardMeshes.get(instanceId);
    if (!mesh) return Promise.resolve();
    
    const zone = this.fieldZones.get(zoneId);
    if (!zone) return Promise.resolve();
    
    const targetPos = zone.position.clone();
    targetPos.y = 0.5; // Hover height
    
    // Determine if it's a summon (from hand) or move
    const isSummon = mesh.position.y < 0.1 && Math.abs(mesh.position.z) > 10;
    
    return new Promise((resolve) => {
      const duration = isSummon ? 800 : 400;
      const startTime = this.clock.getElapsedTime();
      const startPos = mesh.position.clone();
      const startRot = mesh.rotation.clone();
      
      // Target rotation
      const targetRot = new THREE.Euler();
      if (mesh.userData.inDefense) {
        targetRot.x = Math.PI / 2;
      }
      
      const animate = () => {
        const elapsed = this.clock.getElapsedTime() - startTime;
        const progress = Math.min(elapsed / (duration / 1000), 1);
        
        // Easing
        const eased = this.easeOutCubic(progress);
        
        // Position with arc for summoning
        if (isSummon && progress < 0.5) {
          const arcHeight = 5 * Math.sin(progress * Math.PI * 2);
          mesh.position.lerpVectors(startPos, targetPos, eased);
          mesh.position.y += arcHeight * (1 - progress * 2);
        } else {
          mesh.position.lerpVectors(startPos, targetPos, eased);
        }
        
        // Rotation
        mesh.rotation.x = THREE.MathUtils.lerp(startRot.x, targetRot.x, eased);
        mesh.rotation.y = THREE.MathUtils.lerp(startRot.y, targetRot.y, eased);
        mesh.rotation.z = THREE.MathUtils.lerp(startRot.z, targetRot.z, eased);
        
        // Scale pop for summon
        if (isSummon) {
          const scale = 1 + Math.sin(progress * Math.PI) * 0.2;
          mesh.scale.setScalar(scale);
        }
        
        if (progress < 1) {
          requestAnimationFrame(animate);
        } else {
          mesh.position.copy(targetPos);
          mesh.rotation.copy(targetRot);
          mesh.scale.setScalar(1);
          
          // Trigger summon effects
          if (isSummon) {
            this.createSummonEffect(targetPos);
            this.app.sound?.playSafe('summon');
          }
          
          resolve();
        }
      };
      
      animate();
    });
  }
  
  animateCardDraw(instanceId, fromZone, toHandIndex, handSize) {
    const mesh = this.cardMeshes.get(instanceId);
    if (!mesh) return Promise.resolve();
    
    const fromZoneMesh = this.fieldZones.get(fromZone);
    if (!fromZoneMesh) return Promise.resolve();
    
    // Calculate hand position
    const handSpacing = 1.8;
    const handStartX = -(handSize - 1) * handSpacing / 2;
    const targetX = handStartX + toHandIndex * handSpacing;
    const targetPos = new THREE.Vector3(targetX, 0.5, -12);
    
    return new Promise((resolve) => {
      const duration = 600;
      const startTime = this.clock.getElapsedTime();
      const startPos = mesh.position.clone();
      const startRot = mesh.rotation.clone();
      
      // Card should be face down when drawn, then flip up
      const targetRot = new THREE.Euler(0, 0, 0);
      
      const animate = () => {
        const elapsed = this.clock.getElapsedTime() - startTime;
        const progress = Math.min(elapsed / (duration / 1000), 1);
        const eased = this.easeOutCubic(progress);
        
        // Arc motion
        const midPoint = new THREE.Vector3(
          (startPos.x + targetPos.x) / 2,
          8,
          (startPos.z + targetPos.z) / 2
        );
        
        if (progress < 0.5) {
          mesh.position.lerpVectors(startPos, midPoint, eased * 2);
        } else {
          mesh.position.lerpVectors(midPoint, targetPos, (eased - 0.5) * 2);
        }
        
        // Flip animation
        if (progress > 0.3 && progress < 0.7) {
          const flipProgress = (progress - 0.3) / 0.4;
          mesh.rotation.y = THREE.MathUtils.lerp(Math.PI, 0, flipProgress);
        }
        
        if (progress < 1) {
          requestAnimationFrame(animate);
        } else {
          mesh.position.copy(targetPos);
          mesh.rotation.set(0, 0, 0);
          mesh.userData.faceUp = true;
          resolve();
        }
      };
      
      animate();
    });
  }
  
  animateAttack(attackerId, targetId, isDirect = false) {
    const attacker = this.cardMeshes.get(attackerId);
    const target = isDirect ? null : this.cardMeshes.get(targetId);
    
    if (!attacker) return Promise.resolve();
    
    return new Promise((resolve) => {
      const startPos = attacker.position.clone();
      const targetPos = isDirect 
        ? new THREE.Vector3(0, 0.5, target ? target.position.z / 2 : 0)
        : target.position.clone();
      
      // Move attacker towards target
      const duration = 400;
      const startTime = this.clock.getElapsedTime();
      
      const animate = () => {
        const elapsed = this.clock.getElapsedTime() - startTime;
        const progress = Math.min(elapsed / (duration / 1000), 1);
        const eased = this.easeInOutQuad(progress);
        
        if (progress < 0.5) {
          // Move to target
          attacker.position.lerpVectors(startPos, targetPos, eased * 2);
        } else {
          // Return to start
          attacker.position.lerpVectors(targetPos, startPos, (eased - 0.5) * 2);
        }
        
        if (progress < 1) {
          requestAnimationFrame(animate);
        } else {
          attacker.position.copy(startPos);
          
          // Create attack effect
          this.createAttackEffect(startPos, targetPos);
          this.app.sound?.playSafe('attack');
          
          // If target exists, create hit effect
          if (target) {
            setTimeout(() => {
              this.createHitEffect(target.position);
              this.app.sound?.playSafe('damage');
            }, 200);
          }
          
          resolve();
        }
      };
      
      animate();
    });
  }
  
  animateCardDestroy(instanceId) {
    const mesh = this.cardMeshes.get(instanceId);
    if (!mesh) return Promise.resolve();
    
    return new Promise((resolve) => {
      const duration = 500;
      const startTime = this.clock.getElapsedTime();
      const startScale = mesh.scale.clone();
      const startPos = mesh.position.clone();
      
      const animate = () => {
        const elapsed = this.clock.getElapsedTime() - startTime;
        const progress = Math.min(elapsed / (duration / 1000), 1);
        const eased = this.easeInCubic(progress);
        
        // Shrink and fade
        const scale = 1 - eased;
        mesh.scale.setScalar(scale);
        
        // Move to graveyard
        mesh.position.y = startPos.y + eased * 2;
        
        // Rotate randomly
        mesh.rotation.x += 0.05;
        mesh.rotation.z += 0.03;
        
        // Fade material
        if (mesh.material) {
          mesh.material.forEach(mat => {
            if (mat.transparent || mat.opacity < 1) {
              mat.opacity = 1 - eased;
            }
          });
        }
        
        if (progress < 1) {
          requestAnimationFrame(animate);
        } else {
          // Remove mesh
          this.scene.remove(mesh);
          mesh.geometry.dispose();
          mesh.material.forEach(mat => mat.dispose());
          this.cardMeshes.delete(instanceId);
          
          this.createDestroyEffect(startPos);
          this.app.sound?.playSafe('destroy');
          
          resolve();
        }
      };
      
      animate();
    });
  }
  
  createSummonEffect(position) {
    // Particle burst
    const particleCount = 30;
    const geometry = new THREE.BufferGeometry();
    const positions = new Float32Array(particleCount * 3);
    const velocities = new Float32Array(particleCount * 3);
    const colors = new Float32Array(particleCount * 3);
    const sizes = new Float32Array(particleCount);
    
    for (let i = 0; i < particleCount; i++) {
      const angle = Math.random() * Math.PI * 2;
      const radius = Math.random() * 0.5;
      positions[i * 3] = position.x + Math.cos(angle) * radius;
      positions[i * 3 + 1] = position.y + Math.random() * 0.5;
      positions[i * 3 + 2] = position.z + Math.sin(angle) * radius;
      
      velocities[i * 3] = (Math.random() - 0.5) * 2;
      velocities[i * 3 + 1] = Math.random() * 3 + 1;
      velocities[i * 3 + 2] = (Math.random() - 0.5) * 2;
      
      // Gold particles
      colors[i * 3] = 1;
      colors[i * 3 + 1] = 0.85 + Math.random() * 0.15;
      colors[i * 3 + 2] = 0;
      
      sizes[i] = Math.random() * 0.1 + 0.05;
    }
    
    geometry.setAttribute('position', new THREE.BufferAttribute(positions, 3));
    geometry.setAttribute('velocity', new THREE.BufferAttribute(velocities, 3));
    geometry.setAttribute('color', new THREE.BufferAttribute(colors, 3));
    geometry.setAttribute('size', new THREE.BufferAttribute(sizes, 1));
    
    const material = new THREE.PointsMaterial({
      size: 0.1,
      vertexColors: true,
      transparent: true,
      opacity: 1,
      blending: THREE.AdditiveBlending,
      depthWrite: false,
    });
    
    const particles = new THREE.Points(geometry, material);
    particles.position.copy(position);
    this.scene.add(particles);
    
    this.particles.push({
      mesh: particles,
      life: 1,
      maxLife: 1.5,
      type: 'summon',
    });
  }
  
  createAttackEffect(startPos, targetPos) {
    // Slash effect
    const geometry = new THREE.PlaneGeometry(3, 0.5);
    const material = new THREE.MeshBasicMaterial({
      color: 0xffffff,
      transparent: true,
      opacity: 0.8,
      side: THREE.DoubleSide,
      blending: THREE.AdditiveBlending,
    });
    
    const slash = new THREE.Mesh(geometry, material);
    slash.position.lerpVectors(startPos, targetPos, 0.5);
    slash.lookAt(targetPos);
    slash.rotateZ(Math.random() * Math.PI / 4 - Math.PI / 8);
    this.scene.add(slash);
    
    this.particles.push({
      mesh: slash,
      life: 1,
      maxLife: 0.3,
      type: 'slash',
      startScale: slash.scale.clone(),
    });
  }
  
  createHitEffect(position) {
    // Impact particles
    const particleCount = 15;
    const geometry = new THREE.BufferGeometry();
    const positions = new Float32Array(particleCount * 3);
    const velocities = new Float32Array(particleCount * 3);
    const colors = new Float32Array(particleCount * 3);
    const sizes = new Float32Array(particleCount);
    
    for (let i = 0; i < particleCount; i++) {
      positions[i * 3] = position.x + (Math.random() - 0.5) * 0.5;
      positions[i * 3 + 1] = position.y + Math.random() * 0.5;
      positions[i * 3 + 2] = position.z + (Math.random() - 0.5) * 0.5;
      
      const angle = Math.random() * Math.PI * 2;
      const speed = Math.random() * 3 + 1;
      velocities[i * 3] = Math.cos(angle) * speed;
      velocities[i * 3 + 1] = Math.random() * 3 + 1;
      velocities[i * 3 + 2] = Math.sin(angle) * speed;
      
      // Red/orange particles
      colors[i * 3] = 1;
      colors[i * 3 + 1] = 0.3 + Math.random() * 0.4;
      colors[i * 3 + 2] = 0;
      
      sizes[i] = Math.random() * 0.08 + 0.04;
    }
    
    geometry.setAttribute('position', new THREE.BufferAttribute(positions, 3));
    geometry.setAttribute('velocity', new THREE.BufferAttribute(velocities, 3));
    geometry.setAttribute('color', new THREE.BufferAttribute(colors, 3));
    geometry.setAttribute('size', new THREE.BufferAttribute(sizes, 1));
    
    const material = new THREE.PointsMaterial({
      size: 0.08,
      vertexColors: true,
      transparent: true,
      opacity: 1,
      blending: THREE.AdditiveBlending,
      depthWrite: false,
    });
    
    const particles = new THREE.Points(geometry, material);
    particles.position.copy(position);
    this.scene.add(particles);
    
    this.particles.push({
      mesh: particles,
      life: 1,
      maxLife: 1,
      type: 'hit',
    });
  }
  
  createDestroyEffect(position) {
    // Explosion ring + particles
    const ringGeometry = new THREE.RingGeometry(0.5, 1, 32);
    const ringMaterial = new THREE.MeshBasicMaterial({
      color: 0xff4444,
      transparent: true,
      opacity: 0.8,
      side: THREE.DoubleSide,
      blending: THREE.AdditiveBlending,
    });
    
    const ring = new THREE.Mesh(ringGeometry, ringMaterial);
    ring.position.copy(position);
    ring.rotation.x = -Math.PI / 2;
    this.scene.add(ring);
    
    this.particles.push({
      mesh: ring,
      life: 1,
      maxLife: 0.5,
      type: 'ring',
    });
    
    // Particles
    this.createHitEffect(position);
  }
  
  // ============================================
  // PARTICLE UPDATE
  // ============================================
  
  updateParticles(delta) {
    for (let i = this.particles.length - 1; i >= 0; i--) {
      const p = this.particles[i];
      p.life -= delta / p.maxLife;
      
      if (p.life <= 0) {
        this.scene.remove(p.mesh);
        if (p.mesh.geometry) p.mesh.geometry.dispose();
        if (p.mesh.material) p.mesh.material.dispose();
        this.particles.splice(i, 1);
        continue;
      }
      
      const progress = 1 - p.life;
      
      switch (p.type) {
        case 'summon':
        case 'hit':
          // Update particle positions
          if (p.mesh.geometry.attributes.position) {
            const positions = p.mesh.geometry.attributes.position.array;
            const velocities = p.mesh.geometry.attributes.velocity.array;
            const count = positions.length / 3;
            
            for (let j = 0; j < count; j++) {
              positions[j * 3] += velocities[j * 3] * delta;
              positions[j * 3 + 1] += velocities[j * 3 + 1] * delta;
              positions[j * 3 + 2] += velocities[j * 3 + 2] * delta;
              
              // Gravity
              velocities[j * 3 + 1] -= 9.8 * delta;
            }
            
            p.mesh.geometry.attributes.position.needsUpdate = true;
          }
          
          // Fade
          p.mesh.material.opacity = p.life;
          break;
          
        case 'slash':
          p.mesh.scale.x = p.startScale.x * (1 + progress * 2);
          p.mesh.scale.y = p.startScale.y * (1 - progress);
          p.mesh.material.opacity = p.life;
          p.mesh.rotation.z += delta * 10;
          break;
          
        case 'ring':
          p.mesh.scale.setScalar(1 + progress * 3);
          p.mesh.material.opacity = p.life * 0.8;
          break;
      }
    }
  }
  
  // ============================================
  // ANIMATION LOOP
  // ============================================
  
  animate() {
    if (!this.enabled) return;
    
    requestAnimationFrame(() => this.animate());
    if (!this.renderer?.domElement.getClientRects().length) return; // hidden: skip
    const now = performance.now();
    // background scene runs at 30fps behind a duel
    if (document.getElementById('duel-root') && now - (this._lastDraw || 0) < 32) return;
    this._lastDraw = now;
    
    const delta = this.clock.getDelta();
    
    // Update animation mixer
    if (this.mixer) {
      this.mixer.update(delta);
    }
    
    // Update particles
    this.updateParticles(delta);
    
    // Update card hover effects
    this.updateCardHoverEffects();
    
    // Render
    if (this.composer) {
      this.composer.render();
    } else {
      this.renderer.render(this.scene, this.camera);
    }
  }
  
  updateCardHoverEffects() {
    // Subtle glow on hoverable cards
    this.cardMeshes.forEach((mesh, id) => {
      if (mesh.userData.hovered) {
        // Pulse glow
        const time = this.clock.getElapsedTime() * 3;
        const intensity = 0.3 + Math.sin(time) * 0.1;
        
        if (mesh.material) {
          mesh.material.forEach(mat => {
            if (mat.emissive) {
              mat.emissiveIntensity = intensity;
            }
          });
        }
      }
    });
  }
  
  onResize() {
    if (!this.container || !this.renderer || !this.camera) return;
    
    const width = this.container.clientWidth;
    const height = this.container.clientHeight;
    
    this.renderer.setSize(width, height);
    this.renderer.setPixelRatio(Math.min(window.devicePixelRatio, this.quality === 'high' ? 2 : 1.5));
    
    const aspect = width / height;
    const frustumSize = 20;
    this.camera.left = frustumSize * aspect / -2;
    this.camera.right = frustumSize * aspect / 2;
    this.camera.top = frustumSize / 2;
    this.camera.bottom = frustumSize / -2;
    this.camera.updateProjectionMatrix();
    
    if (this.composer) {
      this.composer.setSize(width, height);
    }
  }
  
  setQuality(quality) {
    this.quality = quality;
    // Would need to reinitialize renderer for some changes
    console.log(`Quality set to: ${quality}`);
  }
  
  setEnabled(enabled) {
    this.enabled = enabled;
    if (this.renderer) {
      this.renderer.domElement.style.display = enabled ? 'block' : 'none';
    }
  }
  
  // Raycasting for interaction
  getIntersectedCard(clientX, clientY) {
    if (!this.enabled || !this.renderer) return null;
    
    const rect = this.renderer.domElement.getBoundingClientRect();
    const mouse = new THREE.Vector2(
      ((clientX - rect.left) / rect.width) * 2 - 1,
      -((clientY - rect.top) / rect.height) * 2 + 1
    );
    
    const raycaster = new THREE.Raycaster();
    raycaster.setFromCamera(mouse, this.camera);
    
    const meshes = Array.from(this.cardMeshes.values());
    const intersects = raycaster.intersectObjects(meshes, false);
    
    if (intersects.length > 0) {
      return intersects[0].object;
    }
    
    return null;
  }
  
  getIntersectedZone(clientX, clientY) {
    if (!this.enabled || !this.renderer) return null;
    
    const rect = this.renderer.domElement.getBoundingClientRect();
    const mouse = new THREE.Vector2(
      ((clientX - rect.left) / rect.width) * 2 - 1,
      -((clientY - rect.top) / rect.height) * 2 + 1
    );
    
    const raycaster = new THREE.Raycaster();
    raycaster.setFromCamera(mouse, this.camera);
    
    const zones = Array.from(this.fieldZones.values());
    const intersects = raycaster.intersectObjects(zones, false);
    
    if (intersects.length > 0) {
      return intersects[0].object;
    }
    
    return null;
  }
  
  // Easing functions
  easeOutCubic(t) { return 1 - Math.pow(1 - t, 3); }
  easeInCubic(t) { return t * t * t; }
  easeInOutQuad(t) { return t < 0.5 ? 2 * t * t : 1 - Math.pow(-2 * t + 2, 2) / 2; }
  
  dispose() {
    this.enabled = false;
    
    // Dispose all geometries and materials
    this.cardMeshes.forEach(mesh => {
      mesh.geometry.dispose();
      mesh.material.forEach(mat => mat.dispose());
    });
    this.cardMeshes.clear();
    
    this.fieldZones.forEach(mesh => {
      mesh.geometry.dispose();
      if (mesh.material) {
        if (Array.isArray(mesh.material)) {
          mesh.material.forEach(mat => mat.dispose());
        } else {
          mesh.material.dispose();
        }
      }
    });
    this.fieldZones.clear();
    
    this.particles.forEach(p => {
      p.mesh.geometry.dispose();
      p.mesh.material.dispose();
    });
    this.particles = [];
    
    if (this.renderer) {
      this.renderer.dispose();
      if (this.renderer.domElement.parentNode) {
        this.renderer.domElement.parentNode.removeChild(this.renderer.domElement);
      }
    }
  }
}

// Expose to window
window.ThreeManager = ThreeManager;