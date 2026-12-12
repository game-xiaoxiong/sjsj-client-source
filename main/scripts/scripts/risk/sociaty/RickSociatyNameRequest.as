package risk.sociaty
{
   import data.GameData;
   import data.PlatformAuthData;
   import risk.common.RiskCommonRequest;
   import ui.prompt.PromptControl;
   import utils.HashMap;
   
   public class RickSociatyNameRequest
   {
      
      public function RickSociatyNameRequest()
      {
         super();
      }
      
      public static function checkName(param1:String, param2:Function, param3:Function, param4:Boolean = true, param5:Boolean = false) : void
      {
         var fnError:Function;
         var name:String = param1;
         var fnCallBack:Function = param2;
         var failCallback:Function = param3;
         var showTip:Boolean = param4;
         var checkName:Boolean = param5;
         var map:HashMap = new HashMap();
         var url:String = "http://api.catearsgame.com/game/sociaty/response";
         if(checkName)
         {
            url = "http://api.catearsgame.com/game/role/response";
            map.put("role_name",name);
            map.put("sender_uid",PlatformAuthData.uid + "");
            map.put("sender_rid",GameData.g_id);
            if(GameData.me)
            {
               map.put("sender_name",GameData.me.name);
            }
            else
            {
               map.put("sender_name",GameData.g_id.toString());
            }
         }
         else
         {
            map.put("op_type",2);
            map.put("name",name);
            map.put("notice","");
            map.put("edit_uid",PlatformAuthData.uid + "");
            map.put("edit_rid",GameData.g_id);
            if(GameData.me)
            {
               map.put("edit_name",GameData.me.name);
            }
            else
            {
               map.put("edit_name",GameData.g_id.toString());
            }
         }
         map.put("content",name);
         fnError = function():void
         {
            if(showTip)
            {
               PromptControl.getInstance().showGamePrompt(PromptControl.getInstance().getErrorData(1,0,""),"您输入的文字中存在着违规词，请重新输入！");
            }
            if(Boolean(failCallback))
            {
               failCallback();
            }
         };
         RiskCommonRequest.getInstance().request(url,map,fnCallBack,fnError);
      }
   }
}

