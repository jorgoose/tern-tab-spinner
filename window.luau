--!strict
-- Tern owns the working and waiting states. Only decorate its native sidebar
-- icon; do not infer activity from an agent process merely being alive.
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

@keyframes tab-spinner-turn {
    from {
        background-image: perimeter-gradient(6px, 0, transparent 0%, transparent 55%, var(--tab-spinner-color, var(--accent)) 90%, var(--tab-spinner-color, var(--accent)) 100%);
    }
    to {
        background-image: perimeter-gradient(6px, 1, transparent 0%, transparent 55%, var(--tab-spinner-color, var(--accent)) 90%, var(--tab-spinner-color, var(--accent)) 100%);
    }
}

@media (prefers-reduced-motion: reduce) {
    #sidebar .tn-vt .nav-row.working > .tn-dk::after {
        animation: none;
    }
}
]])
