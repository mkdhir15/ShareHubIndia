import { CapacitorConfig } from '@capacitor/cli';

const config: CapacitorConfig = {
  appId: 'com.sharehubindia.app',
  appName: 'ShareHub India',
  webDir: 'build/web',
  // Uncomment the server section for development to point to your website
  // server: {
  //   url: 'https://sharehubindia.lovable.app/',
  //   cleartext: true
  // },
  plugins: {
    SplashScreen: {
      launchShowDuration: 2000,
      launchAutoHide: true,
      backgroundColor: "#0175C2",
      androidSplashResourceName: "splash",
      androidScaleType: "CENTER_CROP",
      showSpinner: false,
      ios: true,
      android: true
    }
  }
};

export default config;

