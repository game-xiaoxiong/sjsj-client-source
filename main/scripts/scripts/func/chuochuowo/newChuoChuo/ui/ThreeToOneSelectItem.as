package func.chuochuowo.newChuoChuo.ui
{
   import control.prompt.PromptWindowControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import func.chuochuowo.newChuoChuo.ChuoChuoWoModule;
   import ui.activity.PromptMsgCanCallBack;
   import uiComponent.grid.F_absGrid;
   
   public class ThreeToOneSelectItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_grid:F_absGrid;
      
      private var m_btnSelect:SimpleButton;
      
      private var m_prop:PropBaseData;
      
      public function ThreeToOneSelectItem(param1:MovieClip, param2:int)
      {
         var _loc3_:PropBaseData = null;
         super();
         m_content = param1;
         m_grid = new F_absGrid(param2,m_content["fla_gridReward"]);
         m_btnSelect = m_content["fla_btnSelect"];
         m_btnSelect.addEventListener("click",onMouseClick);
         m_index = param2;
         switch(m_index - 1)
         {
            case 0:
               _loc3_ = GameData.g_propList.getProp(5605);
               break;
            case 1:
               _loc3_ = GameData.g_propList.getProp(3105);
               break;
            case 2:
               _loc3_ = GameData.g_propList.getProp(7405);
         }
         m_prop = _loc3_;
         m_grid.addOrUpdateIcon(_loc3_);
      }
      
      protected function onMouseClick(param1:MouseEvent) : void
      {
         var _loc3_:String = "你确定要兑换 " + m_prop.name + "吗？";
         var _loc2_:PromptMsgCanCallBack = new PromptMsgCanCallBack(_loc3_,"提示",3,onOk);
         _loc2_.yesLabel = "确定";
         m_prop.curHeapNum = 1;
         _loc2_.pustProp(m_prop);
         PromptWindowControl.getInstance().prompt(_loc2_);
      }
      
      private function onOk() : void
      {
         ChuoChuoWoModule.getInstance().closeThreeToOne();
         ChuoChuoWoModule.getInstance().afterSelect(m_index,m_prop);
      }
   }
}

