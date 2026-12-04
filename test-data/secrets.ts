export const secrets = {
  username: process.env.SAUCE_USERNAME_STANDARD!,
  password: process.env.SAUCE_PASSWORD_STANDARD!,
  lockedOutUsername: process.env.SAUCE_USERNAME_LOCKEDOUT!,
  lockedOutPassword: process.env.SAUCE_PASSWORD_LOCKEDOUT!,
  invalidUsername: 'invalid_user',
  invalidPassword: 'invalid_password',
};
