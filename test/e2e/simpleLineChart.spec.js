// E2E tests specific to the "simpleLineChart" addon.
//
// The gfiTheme needs the external DWD WFS, so only a smoke test is done here.

const { test } = require("@playwright/test");
const {
    openPortal,
    watchConsoleErrors,
} = require("../../helpers/masterportal.js");

test.describe("[simpleLineChart] smoke-tests", () => {

    test("portal loads without errors when simpleLineChart addon is present", async ({
        page,
    }) => {
        const assertNoErrors = watchConsoleErrors(page);
        await openPortal(page);
        await assertNoErrors();
    });

});
