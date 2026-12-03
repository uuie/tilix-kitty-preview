// Run with gnome-shell-test-tool --headless on an installed GNOME workstation.
import Gio from 'gi://Gio';
import Shell from 'gi://Shell';
import {getAppFavorites} from 'resource:///org/gnome/shell/ui/appFavorites.js';
import {sleep} from 'resource:///org/gnome/shell/ui/scripting.js';

export async function run() {
    const id = 'com.gexperts.Tilix.ImagePreview';
    const desktop = id + '.desktop';
    const profiles = new Gio.Settings({schema_id: 'com.gexperts.Tilix.ProfilesList'});
    const profile = new Gio.Settings({
        schema_id: 'com.gexperts.Tilix.Profile',
        path: '/com/gexperts/Tilix/profiles/' + profiles.get_string('default') + '/',
    });
    // The Shell test tool provides a temporary keyfile settings backend.
    profile.set_string('custom-command', '/usr/bin/sleep 30');
    profile.set_boolean('use-custom-command', true);
    Gio.Settings.sync();

    const favorites = getAppFavorites();
    favorites.addFavorite(desktop);
    const app = favorites.getFavoriteMap()[desktop];
    if (!app)
        throw new Error('Preview desktop entry is missing from the test Dock');
    app.activate();
    for (let i = 0; i < 100; i++) {
        const window = app.get_windows()[0];
        if (window) {
            const tracked = Shell.WindowTracker.get_default().get_window_app(window);
            if (tracked?.get_id() !== desktop || window.get_wm_class() !== id ||
                window.get_gtk_application_id() !== id)
                throw new Error('GNOME assigned a different identity to the preview window');
            print('Dock favorite, tracked window, Wayland app ID and GTK application ID match: ' + id);
            window.delete(global.get_current_time());
            return;
        }
        await sleep(100);
    }
    throw new Error('The pinned preview did not acquire a window');
}
