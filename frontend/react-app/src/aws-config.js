const awsConfig = {
  Auth: {
    Cognito: {
      userPoolId: 'ap-south-1_qhNSLVLW5',
      userPoolClientId: '14mtkl8r6huho9frt055jlqt4j',
      loginWith: {
        email: true,
      },
    }
  },
  API: {
    baseUrl: ''
  }
};

export default awsConfig;
