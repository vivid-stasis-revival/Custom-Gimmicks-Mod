if (main_shader != -1)
{
    draw_set_alpha(1);
    draw_set_color(c_white);
    main_shader();
    draw_surface_stretched(application_surface, 0, 0, 320, 180);
    shader_reset();
}
