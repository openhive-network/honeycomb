# @hiveio/honeycomb

Meta package pointing to the set of Hive-related packages using same versions of their dependencies

## Usage

Install this meta package:

```bash
npm install @hiveio/honeycomb
```

Safely use Hive-related packages in code:

```js
import '@hiveio/beekeeper';
import '@hiveio/wax';
import '@hiveio/hb-auth';
import '@hiveio/workerbee';
```

### Special Configuration for `pnpm` Users

If you prefer to use `pnpm`, you will need to make a special configuration in your project to ensure the proper functioning of our Hive-meta-package. `pnpm` uses a different approach to dependency hoisting, and as a result, some packages might not resolve correctly unless they are hoisted to the root `node_modules` directory.

To handle this, you need to add the following setting to your `.npmrc` file:

```plaintext
public-hoist-pattern[]=@hiveio/*
```

By adding this setting, you instruct `pnpm` to hoist all packages under the `@hiveio` scope to the root `node_modules` directory. This ensures that our Hive-related packages will be resolved correctly, maintaining the stability and consistency that `npm shrinkwrap` provides.

## Development

### Why We Are Using `npm shrinkwrap`

We use `npm shrinkwrap` for our project to ensure consistency and stability in package dependencies across different environments. Creating a `npm-shrinkwrap.json` file locks down the exact version of each package and its dependencies. This guarantees that every installation will have the same package versions, reducing the potential for "it works on my machine" scenarios and making our software more reliable.

To read more about `npm shrinkwrap`, refer to the [official npm shrinkwrap documentation](https://docs.npmjs.com/cli/v8/configuring-npm/shrinkwrap-json).

### Changing versions of dependencies in this meta-package

After successfully updating dependencies in this meta-package, remember to update the [npm-shrinkwrap.json](npm-shrinkwrap.json) file in this repository.

### Note on Package Managers

We are not using `pnpm` nor `yarn` due to our reliance on `npm shrinkwrap`. While `pnpm` and `yarn` offer various advantages such as reduced disk space usage and faster installation times, they do not fully support `npm-shrinkwrap.json`. Our primary goal is to ensure a consistent and stable environment for all developers and deployment stages, which is best achieved with `npm shrinkwrap`.

## License

See license in the [LICENSE.md](https://gitlab.syncad.com/hiveio/honeycomb/-/blob/main/LICENSE.md) file
