exports.handler = async (event) => {
  return {
    statusCode: 200,
    headers: { "Content-Type": "application/json" },
    body: JSON.stringify({
      message: "Hello from AttraHealthcare Service",
      path: event.path,
      httpMethod: event.httpMethod,
      timestamp: new Date().toISOString(),
    }),
  };
};
