import yices;
import core.stdc.stdio : printf, stdout;

void main()
{
    yices_init();
    scope(exit) yices_exit();

    auto intType = yices_int_type();
    auto x = yices_new_uninterpreted_term(intType);
    auto y = yices_new_uninterpreted_term(intType);

    auto ctx = yices_new_context(null);   // default configuration
    scope(exit) yices_free_context(ctx);

    yices_assert_formula(ctx, yices_arith_eq_atom(yices_add(x, y), yices_int32(10)));
    yices_assert_formula(ctx, yices_arith_gt_atom(x, y));

    if (yices_check_context(ctx, null) != YICES_STATUS_SAT)
    {
        printf("no model found\n");
        // yices_print_error(stdout);
        return;
    }

    auto model = yices_get_model(ctx, 1);
    scope(exit) yices_free_model(model);

    int xv, yv;
    yices_get_int32_value(model, x, &xv);
    yices_get_int32_value(model, y, &yv);
    printf("x = %d, y = %d\n", xv, yv);
}