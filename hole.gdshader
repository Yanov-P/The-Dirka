shader_type spatial;

render_mode unshaded, depth_draw_opaque;

void fragment() {
    // ничего не рисуем — материал служит только для записи в stencil
    ALBEDO = vec3(0.0);
    ALPHA = 0.0;
}
