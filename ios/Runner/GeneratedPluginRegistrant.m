//
//  Generated file. Do not edit.
//

// clang-format off

#import "GeneratedPluginRegistrant.h"

#if __has_include(<datadog_flutter_plugin_ios/DatadogSdkPlugin.h>)
#import <datadog_flutter_plugin_ios/DatadogSdkPlugin.h>
#else
@import datadog_flutter_plugin_ios;
#endif

#if __has_include(<datadog_session_replay/DatadogSessionReplayPlugin.h>)
#import <datadog_session_replay/DatadogSessionReplayPlugin.h>
#else
@import datadog_session_replay;
#endif

@implementation GeneratedPluginRegistrant

+ (void)registerWithRegistry:(NSObject<FlutterPluginRegistry>*)registry {
  [DatadogSdkPlugin registerWithRegistrar:[registry registrarForPlugin:@"DatadogSdkPlugin"]];
  [DatadogSessionReplayPlugin registerWithRegistrar:[registry registrarForPlugin:@"DatadogSessionReplayPlugin"]];
}

@end
