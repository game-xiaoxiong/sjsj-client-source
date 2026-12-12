package ui.newTower.data
{
   import ui.prompt.PromptControl;
   import utils.CommonUtils;
   
   public class InformationConfigDataItem
   {
      
      private var m_clueId:int;
      
      private var m_information:String;
      
      public function InformationConfigDataItem(param1:Object)
      {
         super();
         if(CommonUtils.checkHasOwnProperties(param1,["CLueId","Information"]))
         {
            this.m_clueId = int(param1["CLueId"]);
            this.m_information = param1["Information"].toString();
         }
         else
         {
            PromptControl.getInstance().debugText("新卧龙塔情报配置数据有误");
         }
      }
      
      public function get information() : String
      {
         return m_information;
      }
      
      public function get clueId() : int
      {
         return m_clueId;
      }
   }
}

