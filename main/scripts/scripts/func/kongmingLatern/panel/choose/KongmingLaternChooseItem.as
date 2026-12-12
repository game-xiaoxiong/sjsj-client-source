package func.kongmingLatern.panel.choose
{
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.kongmingLatern.KongmingLaternControl;
   import func.kongmingLatern.data.KongmingWishData;
   import ui.prompt.PromptControl;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.DateManage;
   
   public class KongmingLaternChooseItem
   {
      
      private var m_content:MovieClip;
      
      private var m_data:KongmingWishData;
      
      private var m_icon:F_absGrid;
      
      private var m_txtQuota:F_label;
      
      public function KongmingLaternChooseItem(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_icon = new F_absGrid(0,m_content["fla_mcItem"] as MovieClip);
         m_txtQuota = new F_label(m_content["fla_txtQuota"] as TextField);
         m_content.buttonMode = true;
         m_content.addEventListener("click",onChosen);
      }
      
      private function onChosen(param1:MouseEvent) : void
      {
         var _loc3_:int = DateManage.getInstance().getTime().time / 1000;
         var _loc2_:int = KongmingLaternControl.getInstance().allData.nextWishTimeStamp;
         if(_loc2_ > _loc3_)
         {
            PromptControl.getInstance().autoDestroyText("许愿等待状态下不能进行该操作");
            return;
         }
         KongmingLaternControl.getInstance().chooseItem(m_data);
      }
      
      public function reset(param1:KongmingWishData) : void
      {
         var _loc2_:PropBaseData = null;
         m_data = param1;
         if(param1)
         {
            _loc2_ = GameData.g_propList.getProp(param1.itemList[0][0]);
            if(_loc2_)
            {
               _loc2_.curHeapNum = param1.itemList[0][1];
            }
            m_icon.visible = true;
            m_icon.addOrUpdateIcon(_loc2_);
            m_txtQuota.text = "名额：" + param1.maxCount;
         }
         else
         {
            m_icon.visible = false;
            m_txtQuota.text = "";
         }
      }
   }
}

