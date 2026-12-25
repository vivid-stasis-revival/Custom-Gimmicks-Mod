if (main_shader != -1)
{
    draw_set_alpha(1);
    draw_set_color(c_white);
    var _crt = noone;
    if (cc.ENABLE_NON_BASE_FX && variable_instance_exists(cc, "mod_fx_crt") && cc.mod_fx_crt >= 1)
        _crt = instance_find(o_csm_crt_renderer, 0);
    var _crtCaptured = (_crt != noone) && _crt.beginCapture();
    main_shader();
    draw_surface_stretched(application_surface, 0, 0, 320, 180);
    shader_reset();
    if (_crtCaptured)
        _crt.finishCapture();
}
