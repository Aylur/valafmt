public class Misc : Object {
    private static Once<Misc> instance;
    public class uint class_counter;

    construct {
        setup();
    }

    static construct {
        class_init();
    }

    ~Misc() {
        teardown();
    }

    public void locking() {
        lock (counter) {
            counter++;
        }
    }

    public void errors() {
        try {
            risky();
        } catch (IOError e) {
            warning("io: %s", e.message);
        } catch (Error e) {
            warning("other: %s", e.message);
        } finally {
            cleanup();
        }
    }

    public void arrays() {
        int[] fixed = { 1, 2, 3 };
        var multi = new int[3, 4];
        weak Widget w = strong;
        unowned string s = name;
        Widget* raw = &widget;
    }

    public void methods(out int result, ref int state, owned string text) {
        result = state;
        method(out result, ref state);
    }
}

public struct Point {
    public double x;
    public double y;

    public Point(double x, double y) {
        this.x = x;
        this.y = y;
    }
}

public interface Serializable : Object {
    public abstract string serialize();
    public virtual string pretty() {
        return serialize();
    }
}

public void array_params(out unowned size_t offsets[4], int b[2], int c[] = {});
