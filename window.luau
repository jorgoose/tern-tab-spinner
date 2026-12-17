--!strict
-- Tern owns the working and waiting states. Only decorate its native sidebar
-- icon; do not infer activity from an agent process merely being alive.
--
-- Working tabs spin with a rotating conic gradient inside a ring-masked box.
-- Tern paces transform animations at the display's rate (half on battery),
-- while repaint-only animations get a slower beat. The box borrows the row's
-- tab-color dot (.tn-tc), which is empty unless the tab has a color. Tabs with
-- a color, and Tern builds without .tn-tc, keep the perimeter-gradient
-- fallback on the icon's ::after.
tern.css("spinner", [[
#sidebar .tn-vt .nav-row.working > .tn-dk,
#sidebar .tn-vt .nav-row > .tn-dk:has(> .tn-dk-c[data-st='waiting']) {
    position: relative;
    overflow: visible;
}

#sidebar .tn-vt .nav-row.working > .tn-dk::after,
#sidebar .tn-vt .nav-row > .tn-dk:has(> .tn-dk-c[data-st='waiting'])::after {
    content: "";
    position: absolute;
    left: -3px;
    top: -3px;
    right: -3px;
    bottom: -3px;
    box-sizing: border-box;
    padding: 2px;
    border-radius: 6px;
    mask-image: linear-gradient(white, white), linear-gradient(white, white);
    mask-clip: content-box, border-box;
    mask-composite: exclude;
    pointer-events: none;
}

#sidebar .tn-vt .nav-row.working > .tn-dk::after {
    background-image: perimeter-gradient(6px, 0, transparent 0%, transparent 55%, var(--tab-spinner-color, var(--accent)) 90%, var(--tab-spinner-color, var(--accent)) 100%);
    animation: tab-spinner-turn 1s linear infinite;
}

#sidebar .tn-vt .nav-row > .tn-dk:has(> .tn-dk-c[data-st='waiting'])::after {
    background-image: none;
    background-color: var(--tab-spinner-waiting-color, var(--warn));
    animation: none;
}

#sidebar .tn-vt .nav-row.working:not([data-tc]):has(> .tn-tc) > .tn-dk::after {
    content: none;
}

#sidebar .tn-vt .nav-row.working:not([data-tc]) > .tn-tc {
    display: block;
    position: absolute;
    left: 7px;
    top: 50%;
    width: 24px;
    height: 24px;
    margin-top: -12px;
    box-sizing: border-box;
    padding: 2px;
    border-radius: 6px;
    background: none;
    overflow: hidden;
    mask-image: linear-gradient(white, white), linear-gradient(white, white);
    mask-clip: content-box, border-box;
    mask-composite: exclude;
    pointer-events: none;
}

#sidebar .tn-vt .nav-row.working:not([data-tc]) > .tn-tc::before {
    content: "";
    position: absolute;
    left: -6px;
    top: -6px;
    right: -6px;
    bottom: -6px;
    background-image: conic-gradient(transparent 0%, transparent 55%, var(--tab-spinner-color, var(--accent)) 90%, var(--tab-spinner-color, var(--accent)) 100%);
    animation: tab-spinner-rotate 1s linear infinite;
}

@keyframes tab-spinner-rotate {
    from {
        transform: rotate(0deg);
    }
    to {
        transform: rotate(360deg);
    }
}

@keyframes tab-spinner-turn {
    from {
        background-image: perimeter-gradient(6px, 0, transparent 0%, transparent 55%, var(--tab-spinner-color, var(--accent)) 90%, var(--tab-spinner-color, var(--accent)) 100%);
    }
    to {
        background-image: perimeter-gradient(6px, 1, transparent 0%, transparent 55%, var(--tab-spinner-color, var(--accent)) 90%, var(--tab-spinner-color, var(--accent)) 100%);
    }
}

@media (prefers-reduced-motion: reduce) {
    #sidebar .tn-vt .nav-row.working > .tn-dk::after,
    #sidebar .tn-vt .nav-row.working > .tn-tc::before {
        animation: none;
    }
}
]])
