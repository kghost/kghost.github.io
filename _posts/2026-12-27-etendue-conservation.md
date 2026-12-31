---
layout: post
title: '光学扩展量：聚光温度上限与辛几何守恒'
tags:
- physics
- math
mathjax: true
jsxgraph: true
---

用放大镜或凹面镜汇聚太阳光，焦点处的最高温度约为 5,500 °C（太阳表面的有效温度，约 5,778 K）。即便用理想的镜面阵列把照射到整个地球的阳光全部汇聚到同一区域，只要不借助外部能源，最高温度仍然不会超过 5,500 °C。

决定这一上限的物理规律是**光学扩展量（Étendue）守恒**。

---

## 5,500 °C 的温度上限

决定物体温度的是能量密度（瓦特/平方米），而不是总功率（瓦特）。镜子可以增大收集到的总功率，但包围目标的空间立体角最大只有 $$4\pi$$（用单位球面上的立体角 2-形式 $$d\Omega = \sin\theta \, d\theta \wedge d\phi$$ 表示，即 $$\oint_{S^2} d\Omega = 4\pi$$）。当所有方向都被太阳的像填满时，从目标位置向外看，各个方向都是 5,500 °C 的太阳表面，这与将物体直接置于太阳表面等效。继续增大镜面面积只会扩大高温区域的面积，不会提高局部温度。

---

## 几何光学视角：面积与立体角的守恒

透镜或反射镜无法在不增大发散角的前提下压缩真实光束的截面积。

太阳从地球上看不是一个点，而是一个张角约 $$0.53^\circ$$ 的圆盘（半角 $$\theta \approx 0.0046\text{ rad}$$），太阳光本身带有微小的发散角。用透镜组将光束截面积压缩为原来的 $$\frac{1}{2}$$ 时，光束直径缩为原来的 $$\frac{1}{\sqrt{2}}$$。根据几何光学的**拉格朗日不变量**（$$D \cdot \theta = \text{const}$$），发散角会增大为原来的 $$\sqrt{2}$$ 倍。立体角 $$\Omega$$ 正比于 $$\theta^2$$，因此会放大为原来的 2 倍。

截面积减半、立体角翻倍，两者的乘积保持不变：

$$A_{\text{出}} \cdot \Omega_{\text{出}} = \left(\frac{1}{2}A\right)(2\Omega) = A_{\text{入}} \cdot \Omega_{\text{入}}$$

在微分形式下，截面积 2-形式 $$dA = dx \wedge dy$$ 与立体角 2-形式 $$d\Omega = \sin\theta \, d\theta \wedge d\phi$$ 的外积构成四维体积元 $$dA \wedge d\Omega$$，上述关系即为其积分守恒。光束变细的同时，发散角也随之变大。

<div class="md-plot-card">
  <div id="jxg-beam-readout" class="md-plot__readout"><span>A<sub>出</sub>/A<sub>入</sub> = 0.25</span><span>Ω<sub>出</sub>/Ω<sub>入</sub> = 4.00</span><span>A·Ω = 1.00</span></div>
  <div id="jxg-beam-compressor" class="md-plot jxgbox"></div>
  <div class="md-plot__controls">
    <div class="md-plot__control-group">
      <label class="md-slider-row" for="jxg-beam-k">
        <span class="md-slider-row__label">缩束比 k</span>
        <input id="jxg-beam-k" class="md-slider" type="range" min="0.35" max="1.00" step="0.05" value="0.50">
        <span id="jxg-beam-k-val" class="md-slider-row__value">0.50</span>
      </label>
    </div>
  </div>
  <div class="md-plot__caption">图 1：透镜缩束光路——截面积 A 由光束直径 D 决定，发散半角 θ 是边缘光线与光轴的夹角。拖动右下角滑块减小缩束比 k，光束变细的同时发散角必然变大</div>
</div>
<script>
registerJXG('jxg-beam-compressor', function (JXG, id, t) {
  var kInput = document.getElementById('jxg-beam-k');
  var kValEl = document.getElementById('jxg-beam-k-val');
  var readoutEl = document.getElementById('jxg-beam-readout');
  var kv = parseFloat(kInput.value);
  function syncSlider(el) {
    var min = parseFloat(el.min), max = parseFloat(el.max), val = parseFloat(el.value);
    el.style.setProperty('--md-slider-pct', ((val - min) / (max - min) * 100) + '%');
  }
  function syncReadout() {
    kValEl.textContent = kv.toFixed(2);
    readoutEl.innerHTML =
      '<span>A<sub>出</sub>/A<sub>入</sub> = ' + (kv * kv).toFixed(2) + '</span>' +
      '<span>Ω<sub>出</sub>/Ω<sub>入</sub> = ' + (1 / (kv * kv)).toFixed(2) + '</span>' +
      '<span>A·Ω = 1.00</span>';
    syncSlider(kInput);
  }
  syncReadout();
  var board = JXG.JSXGraph.initBoard(id, {
    boundingbox: [-5.4, 2.2, 5.4, -2.45],
    axis: false,
    showCopyright: false,
    showNavigation: false,
    keepAspectRatio: false,
    pan: { enabled: false },
    zoom: { enabled: false },
    registerEvents: { fullscreen: false, keyboard: false, pointer: false, resize: true, wheel: false }
  });
  var xL = -4.9, x1 = -2.1, x2 = 0.9, xR = 4.9, L = x2 - x1;
  var R1 = 1.45, tan1 = 0.16;
  var xf = function () { return x1 + L / (1 + kv); };
  var R2 = function () { return kv * R1; };
  var tan2 = function () { return tan1 / kv; };
  var xCross = function () { return x2 + kv * L; };
  // Optical axis
  board.create('segment', [[xL, 0], [xR, 0]], { strokeColor: t.axis, strokeWidth: 1, dash: 2, fixed: true, highlight: false });
  // Shaded beam envelopes (showing cross-section A_in and A_out)
  board.create('polygon', [[xL, R1], [x1, R1], [x1, -R1], [xL, -R1]], {
    fillColor: t.primary, fillOpacity: 0.12,
    borders: { strokeColor: t.primary, strokeWidth: 1.8, fixed: true, highlight: false },
    vertices: { visible: false, fixed: true }, highlight: false, fixed: true
  });
  board.create('polygon', [
    [x1, R1], [xf, 0], [x1, -R1]
  ], {
    fillColor: t.primary, fillOpacity: 0.07,
    borders: { strokeColor: t.primary, strokeWidth: 1.2, dash: 1, fixed: true, highlight: false },
    vertices: { visible: false, fixed: true }, highlight: false, fixed: true
  });
  board.create('polygon', [
    [xf, 0], [x2, function () { return R2(); }], [x2, function () { return -R2(); }]
  ], {
    fillColor: t.tertiary, fillOpacity: 0.08,
    borders: { strokeColor: t.tertiary, strokeWidth: 1.2, dash: 1, fixed: true, highlight: false },
    vertices: { visible: false, fixed: true }, highlight: false, fixed: true
  });
  board.create('polygon', [
    [x2, function () { return R2(); }],
    [xR, function () { return R2(); }],
    [xR, function () { return -R2(); }],
    [x2, function () { return -R2(); }]
  ], {
    fillColor: t.tertiary, fillOpacity: 0.14,
    borders: { strokeColor: t.tertiary, strokeWidth: 1.8, fixed: true, highlight: false },
    vertices: { visible: false, fixed: true }, highlight: false, fixed: true
  });
  // Lenses
  board.create('segment', [[x1, -1.85], [x1, 1.85]], { strokeColor: t.text, strokeWidth: 2.4, firstArrow: true, lastArrow: true, fixed: true, highlight: false });
  board.create('segment', [[x2, -1.55], [x2, 1.55]], { strokeColor: t.text, strokeWidth: 2.4, firstArrow: true, lastArrow: true, fixed: true, highlight: false });
  board.create('text', [x1, -2.18, '透镜 1'], { fontSize: 12, anchorX: 'middle', strokeColor: t.muted, cssStyle: 'white-space:nowrap', fixed: true, highlight: false });
  board.create('text', [x2, -1.92, '透镜 2'], { fontSize: 12, anchorX: 'middle', strokeColor: t.muted, cssStyle: 'white-space:nowrap', fixed: true, highlight: false });
  // Divergence rays (+theta and -theta chief rays through center of Lens 1)
  var yIn = (x1 - xL) * tan1;
  var yAt2 = L * tan1;
  var yOut = function () { return yAt2 - (xR - x2) * tan2(); };
  board.create('segment', [[xL, -yIn], [x1, 0]], { strokeColor: t.secondary, strokeWidth: 1.8, fixed: true, highlight: false });
  board.create('segment', [[xL, yIn], [x1, 0]], { strokeColor: t.secondary, strokeWidth: 1.8, fixed: true, highlight: false });
  board.create('segment', [[x1, 0], [x2, yAt2]], { strokeColor: t.secondary, strokeWidth: 1.4, dash: 2, fixed: true, highlight: false });
  board.create('segment', [[x1, 0], [x2, -yAt2]], { strokeColor: t.secondary, strokeWidth: 1.4, dash: 2, fixed: true, highlight: false });
  board.create('segment', [[x2, yAt2], [xR, yOut]], { strokeColor: t.secondary, strokeWidth: 1.8, fixed: true, highlight: false });
  board.create('segment', [[x2, -yAt2], [xR, function () { return -yOut(); }]], { strokeColor: t.secondary, strokeWidth: 1.8, fixed: true, highlight: false });
  // Angle arcs for theta_in and theta_out
  var arcR1 = 1.15;
  board.create('curve', [
    function (u) { return x1 - arcR1 * Math.cos(u); },
    function (u) { return arcR1 * Math.sin(u); },
    0, Math.atan(tan1)
  ], { strokeColor: t.secondary, strokeWidth: 2, fixed: true, highlight: false });
  board.create('text', [x1 - 1.55, 0.48, 'θ入'], { fontSize: 13, strokeColor: t.secondary, cssStyle: 'font-weight:700;white-space:nowrap', fixed: true, highlight: false });
  var arcR2 = 0.72;
  board.create('curve', [
    function (u) { return xCross() + arcR2 * Math.cos(u); },
    function (u) { return arcR2 * Math.sin(u); },
    0, function () { return Math.atan(tan2()); }
  ], { strokeColor: t.secondary, strokeWidth: 2, fixed: true, highlight: false });
  board.create('text', [function () { return xCross() + 0.78; }, 0.36, 'θ出'], { fontSize: 13, strokeColor: t.secondary, cssStyle: 'font-weight:700;white-space:nowrap', fixed: true, highlight: false });
  // Diameter / Area annotations
  board.create('segment', [[-4.35, -R1], [-4.35, R1]], { strokeColor: t.primary, strokeWidth: 1.5, firstArrow: true, lastArrow: true, fixed: true, highlight: false });
  board.create('text', [-4.9, R1 + 0.28, '截面积 A入'], { fontSize: 12, anchorX: 'left', strokeColor: t.primary, cssStyle: 'font-weight:600;white-space:nowrap', fixed: true, highlight: false });
  board.create('segment', [[4.55, function () { return -R2(); }], [4.55, function () { return R2(); }]], { strokeColor: t.tertiary, strokeWidth: 1.5, firstArrow: true, lastArrow: true, fixed: true, highlight: false });
  board.create('text', [4.9, function () { return R2() + 0.28; }, '截面积 A出'], { fontSize: 12, anchorX: 'right', strokeColor: t.tertiary, cssStyle: 'font-weight:600;white-space:nowrap', fixed: true, highlight: false });
  kInput.oninput = function () {
    kv = parseFloat(kInput.value);
    syncReadout();
    board.update();
  };
  return board;
});
</script>

不断压缩光束面积，发散角会不断增大，直到填满整个半球方向（投影立体角为 $$\pi$$）为止。由太阳张角算出的初始立体角约为 $$\Omega_\odot \approx 6.8 \times 10^{-5}\text{ sr}$$，对应的理论最大聚光比为：

$$\frac{A_{\text{入}}}{A_{\text{出}}} = \frac{\pi}{\Omega_\odot} \approx 46{,}000$$

地球轨道上的太阳常数约为 $$1360\text{ W/m}^2$$，乘以最大聚光比后，恰好等于太阳表面的辐射通量密度：

$$1360 \times 46{,}000 \approx 6.26 \times 10^7\text{ W/m}^2 = \sigma (5778\text{ K})^4$$

如果光束在数学上严格平行（发散角为 0），其立体角测度 $$\Omega = 0$$，辐射亮度退化为狄拉克 $$\delta$$ 函数，压缩截面积时乘积仍为 0，不违背上述关系。但在现实中，截面直径为 $$D$$ 的光束受衍射限制，必然存在最小发散角 $$\theta \approx \lambda / D$$，因此不存在发散角严格为 0 的光束。

---

## 光学扩展量与辐射亮度

在折射率为 $$n$$ 的一般介质中，**光学扩展量（Étendue）**定义为截面面积 2-形式 $$dA$$ 与方向立体角 2-形式 $$d\Omega$$ 构成的 4-形式积分：

$$G = \int_{\mathcal{D}} n^2 \cos\theta \, dA \wedge d\Omega$$

其中 $$dA = dx \wedge dy$$ 是光束截面元，$$d\Omega = \sin\theta \, d\theta \wedge d\phi$$ 是方向立体角元，$$\theta$$ 是光线与截面法线的夹角（$$\cos\theta$$ 是投影因子）。

在无损耗的被动光学系统中，光学扩展量不会减小，即 $$G_{\text{出}} \ge G_{\text{入}}$$。由此可以导出**辐射亮度** $$L = d\Phi / dG$$（单位面积、单位立体角内的光功率）满足：

$$\frac{L_{\text{出}}}{n_{\text{出}}^2} \le \frac{L_{\text{入}}}{n_{\text{入}}^2}$$

在空气或真空（$$n \approx 1$$）中，焦点处的辐射亮度 $$L$$ 不会超过太阳表面的辐射亮度 $$L_\odot$$。对包围目标的闭合曲面 $$S$$ 求总入射辐射功率：

$$\Phi = \oint_S \int_{2\pi} L \cos\theta \, d\Omega \wedge dA$$

其中半球投影积分的上限为：

$$\int_{2\pi} \cos\theta \, d\Omega = \int_0^{\pi/2}\int_0^{2\pi} \cos\theta\sin\theta \, d\theta \wedge d\phi = \pi$$

因此，单位面积接收功率的上限为：

$$\frac{\Phi}{A} \le \pi L_\odot = \sigma T_\odot^4$$

<div class="md-plot-card">
  <div id="jxg-etendue-readout" class="md-plot__readout">有效投影 dA·cos θ = 0.79 dA</div>
  <div id="jxg-etendue-3d" class="md-plot md-plot--3d jxgbox"></div>
  <div class="md-plot__controls">
    <div class="md-plot__control-group">
      <label class="md-slider-row" for="jxg-etendue-th">
        <span class="md-slider-row__label">倾角 θ</span>
        <input id="jxg-etendue-th" class="md-slider md-slider--secondary" type="range" min="0" max="72" step="1" value="38">
        <span id="jxg-etendue-th-val" class="md-slider-row__value">38°</span>
      </label>
      <label class="md-slider-row" for="jxg-etendue-az">
        <span class="md-slider-row__label">方位角 φ</span>
        <input id="jxg-etendue-az" class="md-slider" type="range" min="0" max="360" step="1" value="57">
        <span id="jxg-etendue-az-val" class="md-slider-row__value">57°</span>
      </label>
      <label class="md-slider-row" for="jxg-etendue-el">
        <span class="md-slider-row__label">仰角 α</span>
        <input id="jxg-etendue-el" class="md-slider" type="range" min="5" max="65" step="1" value="18">
        <span id="jxg-etendue-el-val" class="md-slider-row__value">18°</span>
      </label>
    </div>
  </div>
  <div class="md-plot__caption">图 2：光学扩展量各物理量的 3D 几何定义——底面微元 dA、法线夹角 θ、以及光锥在单位球面上截出的立体角 dΩ（可通过右下角滑块调节倾角 θ 与 3D 视角）</div>
</div>
<script>
registerJXG('jxg-etendue-3d', function (JXG, id, t) {
  var thInput = document.getElementById('jxg-etendue-th');
  var azInput = document.getElementById('jxg-etendue-az');
  var elInput = document.getElementById('jxg-etendue-el');
  var thValEl = document.getElementById('jxg-etendue-th-val');
  var azValEl = document.getElementById('jxg-etendue-az-val');
  var elValEl = document.getElementById('jxg-etendue-el-val');
  var readoutEl = document.getElementById('jxg-etendue-readout');
  var thDeg = parseFloat(thInput.value);
  var azDeg = parseFloat(azInput.value);
  var elDeg = parseFloat(elInput.value);
  var th = function () { return thDeg * Math.PI / 180; };
  function syncSlider(el) {
    var min = parseFloat(el.min), max = parseFloat(el.max), val = parseFloat(el.value);
    el.style.setProperty('--md-slider-pct', ((val - min) / (max - min) * 100) + '%');
  }
  function syncUI() {
    thValEl.textContent = Math.round(thDeg) + '°';
    azValEl.textContent = Math.round(azDeg) + '°';
    elValEl.textContent = Math.round(elDeg) + '°';
    readoutEl.textContent = '有效投影 dA·cos θ = ' + Math.cos(th()).toFixed(2) + ' dA';
    syncSlider(thInput);
    syncSlider(azInput);
    syncSlider(elInput);
  }
  syncUI();
  var board = JXG.JSXGraph.initBoard(id, {
    boundingbox: [-3.1, 1.82, 3.1, -2.60],
    axis: false,
    showCopyright: false,
    showNavigation: false,
    keepAspectRatio: true,
    pan: { enabled: false },
    zoom: { enabled: false },
    registerEvents: { fullscreen: false, keyboard: false, pointer: false, resize: true, wheel: false }
  });
  var view = board.create('view3d', [
    [-2.5, -2.45], [5.0, 5.0],
    [[-1.2, 1.2], [-1.2, 1.2], [0, 1.35]]
  ], {
    projection: 'parallel',
    az: {
      pointer: { enabled: false },
      keyboard: { enabled: false },
      slider: { visible: false, start: azDeg * Math.PI / 180 }
    },
    el: {
      pointer: { enabled: false },
      keyboard: { enabled: false },
      slider: { visible: false, start: elDeg * Math.PI / 180 }
    },
    xPlaneRear: { visible: false },
    yPlaneRear: { visible: false },
    zPlaneRear: { fillColor: t.grid, fillOpacity: 0.2, fixed: true, highlight: false },
    xAxis: { strokeColor: t.axis, name: '', withLabel: false, fixed: true, highlight: false },
    yAxis: { strokeColor: t.axis, name: '', withLabel: false, fixed: true, highlight: false },
    zAxis: { strokeColor: t.axis, name: '', withLabel: false, fixed: true, highlight: false }
  });
  // Unit hemisphere wireframe
  view.create('parametricsurface3d', [
    function (u, v) { return Math.sin(u) * Math.cos(v); },
    function (u, v) { return Math.sin(u) * Math.sin(v); },
    function (u, v) { return Math.cos(u); },
    [0, Math.PI / 2],
    [0, 2 * Math.PI]
  ], {
    stepsU: 8, stepsV: 18,
    strokeColor: t.muted, strokeWidth: 1.15, strokeOpacity: 0.8,
    fillColor: t.primary, fillOpacity: 0.14,
    fixed: true, highlight: false
  });
  // Surface element dA on z=0 plane (strictly fixed)
  var s = 0.24;
  var dAPoly = view.create('polygon3d', [[-s, -s, 0], [s, -s, 0], [s, s, 0], [-s, s, 0]], {
    fillColor: t.primary, fillOpacity: 0.35,
    strokeColor: t.primary, strokeWidth: 2,
    vertices: { visible: false, fixed: true },
    borders: { fixed: true, highlight: false },
    fixed: true, highlight: false
  });
  dAPoly.isDraggable = false;
  if (dAPoly.element2D) {
    dAPoly.element2D.setAttribute({ fixed: true, highlight: false });
    dAPoly.element2D.isDraggable = false;
  }
  view.create('point3d', [0.36, -0.36, 0], {
    name: 'dA', size: 0, fixed: true, highlight: false,
    label: { offset: [4, -4], strokeColor: t.primary, cssStyle: 'font-weight:700;font-size:13px', fixed: true, highlight: false }
  });
  // Surface normal vector n
  view.create('line3d', [[0, 0, 0], [0, 0, 1.26]], {
    strokeColor: t.text, strokeWidth: 2.5, lastArrow: true, fixed: true, highlight: false
  });
  view.create('point3d', [0, 0, 1.32], {
    name: '法线 n', size: 0, fixed: true, highlight: false,
    label: { offset: [6, 4], strokeColor: t.text, cssStyle: 'font-weight:700;font-size:12px', fixed: true, highlight: false }
  });
  // Central ray along (sin th, 0, cos th)
  view.create('line3d', [[0, 0, 0], [function () { return Math.sin(th()); }, 0, function () { return Math.cos(th()); }]], {
    strokeColor: t.secondary, strokeWidth: 2.5, lastArrow: true, fixed: true, highlight: false
  });
  // Angle arc theta between normal (+z) and central ray
  view.create('curve3d', [
    function (u) { return 0.45 * Math.sin(u); },
    function () { return 0; },
    function (u) { return 0.45 * Math.cos(u); },
    [0, function () { return th(); }]
  ], { strokeColor: t.secondary, strokeWidth: 2.2, fixed: true, highlight: false });
  view.create('point3d', [
    function () { return 0.58 * Math.sin(th() * 0.5); },
    0,
    function () { return 0.58 * Math.cos(th() * 0.5); }
  ], {
    name: 'θ', size: 0, fixed: true, highlight: false,
    label: { offset: [2, 2], strokeColor: t.secondary, cssStyle: 'font-weight:700;font-size:14px', fixed: true, highlight: false }
  });
  // Solid angle cone (half-angle alpha = 0.24 rad) & spherical patch dOmega on unit sphere
  var alpha = 0.24;
  var coneX = function (v) { return Math.cos(alpha) * Math.sin(th()) + Math.sin(alpha) * Math.cos(v) * Math.cos(th()); };
  var coneY = function (v) { return Math.sin(alpha) * Math.sin(v); };
  var coneZ = function (v) { return Math.cos(alpha) * Math.cos(th()) - Math.sin(alpha) * Math.cos(v) * Math.sin(th()); };
  view.create('curve3d', [coneX, coneY, coneZ, [0, 2 * Math.PI]], {
    strokeColor: t.tertiary, strokeWidth: 2.4, fixed: true, highlight: false
  });
  [0, Math.PI / 2, Math.PI, 1.5 * Math.PI].forEach(function (v0) {
    view.create('line3d', [
      [0, 0, 0],
      [function () { return coneX(v0); }, function () { return coneY(v0); }, function () { return coneZ(v0); }]
    ], { strokeColor: t.tertiary, strokeWidth: 1.3, strokeOpacity: 0.75, fixed: true, highlight: false });
  });
  view.create('point3d', [
    function () { return 1.12 * Math.sin(th()); },
    0.16,
    function () { return 1.12 * Math.cos(th()); }
  ], {
    name: '立体角 dΩ', size: 0, fixed: true, highlight: false,
    label: { offset: [6, 0], strokeColor: t.tertiary, cssStyle: 'font-weight:700;font-size:13px', fixed: true, highlight: false }
  });
  thInput.oninput = function () {
    thDeg = parseFloat(thInput.value);
    syncUI();
    board.update();
  };
  function syncViewAngles() {
    azDeg = parseFloat(azInput.value);
    elDeg = parseFloat(elInput.value);
    syncUI();
    view.setView(azDeg * Math.PI / 180, elDeg * Math.PI / 180);
  }
  azInput.oninput = syncViewAngles;
  elInput.oninput = syncViewAngles;
  return board;
});
</script>

这一结论与**热力学第二定律**一致。根据光路可逆性，若目标温度超过 5,500 °C，目标发出的热辐射会沿原光路返回太阳，导致热量自发从低温处流向高温处，与热力学第二定律矛盾。

将目标浸没在高折射率介质（例如折射率 $$n \approx 2.4$$ 的钻石）中时，焦点处的辐射亮度可以提高到 $$n^2 L_\odot$$。但物体自身向该介质发出的黑体辐射也会同步增大 $$n^2$$ 倍，收支抵消，热平衡温度依然为 5,500 °C。

---

## 相空间与刘维尔定理

从经典力学的角度看，光学扩展量 $$G$$ 等价于相空间体积。

定义光学动量 $$\mathbf{p} = n\hat{\mathbf{s}}$$（方向沿光线，大小为折射率 $$n$$），其横向分量为 $$p_x = n\sin\theta\cos\phi$$、$$p_y = n\sin\theta\sin\phi$$。计算外积可得：

$$dp_x \wedge dp_y = n^2 \cos\theta \sin\theta \, d\theta \wedge d\phi = n^2 \cos\theta \, d\Omega$$

代入 $$G$$ 的定义后，光学扩展量即为光子在横截面四维相空间 $$(x, y, p_x, p_y)$$ 中占据的体积：

$$G = \int_{\mathcal{D}} dx \wedge dy \wedge dp_x \wedge dp_y$$

根据经典力学的**刘维尔定理（Liouville's Theorem）**，孤立、可逆的哈密顿系统在演化过程中严格保持相空间体积不变。

实际应用中出现光学扩展量变化的情况，通常对应以下三种边界条件：

1. **自由度耦合**：上述 $$G$$ 仅统计了空间和方向自由度，未包含频率（能量）和偏振。在倍频等非线性光学过程中，横向 $$G$$ 可以减小，相应的相空间体积转移到了能量维度。
2. **像差**：像差不会引入漫反射，微观（细粒度）上的相空间体积严格不变，但相空间区域会被拉伸扭曲成细丝，导致宏观（粗粒度）包络面积膨胀，可用亮度下降。
3. **不可逆散射**：光线经白墙或毛玻璃漫反射后，方向分布扩展到整个 $$2\pi$$ 立体角，$$G$$ 不可逆地增大，无法再通过镜面复原。

---

## 跨领域的对应关系

光学扩展量守恒在统计热力学和量子力学中均有直接对应：

| 领域 | 核心守恒量 | 可逆演化 | 不可逆过程 |
| --- | --- | --- | --- |
| 几何光学 | 光学扩展量 $$G$$ | 反射、折射（$$\Delta G = 0$$） | 漫反射、散射（$$\Delta G > 0$$） |
| 经典力学 | 相空间体积 $$\Omega_{\text{phase}}$$ | 哈密顿演化（刘维尔定理） | 摩擦、耗散 |
| 统计热力学 | 熵 $$S = k_B \ln \Omega_{\text{phase}}$$ | 等熵过程（$$\Delta S = 0$$） | 熵增（$$\Delta S > 0$$） |
| 量子力学 | 冯·诺依曼熵 $$S(\rho) = -\mathrm{Tr}(\rho \ln \rho)$$ | 幺正演化 $$e^{-iHt/\hbar}$$ | 测量、退相干 |

突破 5,500 °C 上限的方法，是打破孤立、可逆的被动演化。例如先用光伏电池将太阳能转化为电能，再驱动激光器或电弧炉，其本质是通过外部做功和散热将熵排向环境，从而在局部压缩相空间。

---

## 辛几何证明

在**辛几何（Symplectic Geometry）**中，光学扩展量守恒可以通过微分形式直接证明。

在相空间 $$(\mathbf{q}, \mathbf{p})$$ 中，定义**庞加莱 1-形式**（其沿光线的积分 $$\int \theta = \int n\,ds$$ 即为光程）：

$$\theta = \mathbf{p} \cdot d\mathbf{q} = p_x \, dx + p_y \, dy + p_z \, dz$$

对 $$\theta$$ 取外微分，得到**辛 2-形式**：

$$\omega = d\theta = dp_x \wedge dx + dp_y \wedge dy + dp_z \wedge dz$$

取横截面（$$dz = 0$$）上的限制 $$\omega_\perp = dp_x \wedge dx + dp_y \wedge dy$$，其外积平方即为四维相空间体积元：

$$\Omega_G = \frac{1}{2}\omega_\perp \wedge \omega_\perp = dp_x \wedge dx \wedge dp_y \wedge dy$$

光学扩展量可以写为 $$G = \int_{\mathcal{D}} \Omega_G$$。证明分为四步：

1. **构造光学哈密顿量**：几何光学的程函方程对应的哈密顿量为

   $$H(\mathbf{q}, \mathbf{p}) = \frac{1}{2}\left(\|\mathbf{p}\|^2 - n^2(\mathbf{q})\right) = 0$$

   光线在相空间中的演化由哈密顿矢量场 $$X_H$$ 生成的流 $$\Phi_t$$ 描述，满足内乘关系 $$\iota_{X_H}\omega = -dH$$。

2. **应用嘉当魔术公式**：辛 2-形式 $$\omega$$ 沿光线流 $$X_H$$ 的李导数为

   $$\mathcal{L}_{X_H}\omega = d(\iota_{X_H}\omega) + \iota_{X_H}(d\omega)$$

3. **利用外微分幂零性 $$d^2 = 0$$**：
   - 由 $$\omega = d\theta$$ 可得 $$d\omega = d^2\theta = 0$$；
   - 代入 $$\iota_{X_H}\omega = -dH$$ 可得 $$d(\iota_{X_H}\omega) = -d^2 H = 0$$。

   两项均为零，因此辛结构沿光线流守恒：

   $$\mathcal{L}_{X_H}\omega = 0$$

4. **推广到体积元**：由李导数的莱布尼茨法则，体积元 $$\Omega_G = \frac{1}{2}\omega \wedge \omega$$ 同样满足

   $$\mathcal{L}_{X_H}\Omega_G = \frac{1}{2}(\mathcal{L}_{X_H}\omega)\wedge\omega + \frac{1}{2}\omega\wedge(\mathcal{L}_{X_H}\omega) = 0$$

   由此可知光线演化映射 $$\Phi_t$$ 保持体积元不变（$$\Phi_t^*\Omega_G = \Omega_G$$），任意光束截面的光学扩展量严格守恒：

   $$G(\mathcal{D}_t) = \int_{\Phi_t(\mathcal{D}_0)} \Omega_G = \int_{\mathcal{D}_0} \Phi_t^*\Omega_G = \int_{\mathcal{D}_0} \Omega_G = G(\mathcal{D}_0)$$

上述推导也直接对应了守恒律的适用范围：

- **连续介质**：由连续哈密顿流 $$\Phi_t$$ 支配，$$G$$ 严格守恒。
- **镜面与透镜界面**：反射定律和斯涅尔定律在局部构成离散的辛同胚，同样保持 $$\omega_\perp$$ 与 $$G$$ 不变。
- **漫反射与随机散射**：破坏了单值的哈密顿流与拉回映射，守恒前提不再成立。
