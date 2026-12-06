/* ============================================================
   手机端：每次打开新页面 / 刷新 / 路由跳转，都回到最小缩放
   只在触摸设备生效，电脑端完全不受影响
   ============================================================ */
(function () {
    'use strict';

    // 仅手机 / 平板生效
    var isMobile = /Android|iPhone|iPad|iPod|Windows Phone|Mobile/i.test(navigator.userAgent) ||
                   (window.matchMedia && window.matchMedia('(pointer: coarse)').matches);
    if (!isMobile) return;

    var BASE = 'width=1200, initial-scale=1, minimum-scale=0.2, maximum-scale=5.0, user-scalable=yes';

    function getMeta() {
        var m = document.querySelector('meta[name="viewport"]');
        if (!m) {
            m = document.createElement('meta');
            m.setAttribute('name', 'viewport');
            document.head.appendChild(m);
        }
        return m;
    }

    var lastHash = location.hash;
    var busy = false;

    // 强制回到"适应屏幕"的初始缩放
    function forceFit() {
        if (busy) return;
        busy = true;

        var m = getMeta();

        // 第一步：临时锁定为 1 倍，浏览器会丢弃当前的缩放级别
        m.setAttribute('content',
            'width=1200, initial-scale=1, minimum-scale=1, maximum-scale=1, user-scalable=no');

        // 触发重排，让浏览器立刻应用
        void document.documentElement.offsetHeight;

        // 第二步：恢复可缩放（此时已处于初始缩放状态）
        setTimeout(function () {
            m.setAttribute('content', BASE);
            window.scrollTo(0, 0);
            busy = false;
        }, 60);
    }

    // 1. 页面从缓存恢复 / 前进后退
    window.addEventListener('pageshow', function (e) {
        forceFit();
    });

    // 2. 从后台切回前台
    document.addEventListener('visibilitychange', function () {
        if (!document.hidden) forceFit();
    });

    // 3. SPA 路由跳转（hash 模式）
    window.addEventListener('hashchange', function () {
        lastHash = location.hash;
        forceFit();
    });
    window.addEventListener('popstate', forceFit);

    // 4. 兜底：轮询 hash 变化（部分路由不触发 hashchange）
    setInterval(function () {
        if (location.hash !== lastHash) {
            lastHash = location.hash;
            forceFit();
        }
    }, 250);

    // 5. 首次进入
    if (document.readyState === 'loading') {
        document.addEventListener('DOMContentLoaded', forceFit);
    } else {
        forceFit();
    }
})();
