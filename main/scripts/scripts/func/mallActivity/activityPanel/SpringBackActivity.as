package func.mallActivity.activityPanel
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.springsignin.SpringSignInData;
   import func.springsignin.TaskCompliPanel;
   import ui.prompt.PromptControl;
   import uiComponent.button.F_button;
   import utils.DateManage;
   
   public class SpringBackActivity
   {
      
      private var m_mcView:MovieClip;
      
      private var m_btnExchange:F_button;
      
      private var m_vecItems:Vector.<SrpingBackItem>;
      
      private var m_panelTaskComp:TaskCompliPanel;
      
      public function SpringBackActivity(param1:MovieClip)
      {
         super();
         m_mcView = param1;
         initPanel();
      }
      
      private function initPanel() : void
      {
         var _loc1_:int = 0;
         m_vecItems = new Vector.<SrpingBackItem>();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            m_vecItems.push(new SrpingBackItem(m_mcView["fla_mcItem" + _loc1_]));
            _loc1_++;
         }
         m_panelTaskComp = new TaskCompliPanel(m_mcView["fla_mcComp"] as MovieClip);
         refresh();
      }
      
      public function setVisible(param1:Boolean) : void
      {
         if(m_mcView == null)
         {
            return;
         }
         m_mcView.visible = param1;
         if(param1)
         {
            refresh();
         }
      }
      
      public function refresh() : void
      {
         var _loc1_:int = 0;
         if(m_mcView == null)
         {
            return;
         }
         var _loc2_:String = DateManage.getInstance().getDistanceTimeStr(DateManage.getInstance().getTime(),new Date(2014,7,8));
         m_mcView["fla_txtDay"].text = _loc2_;
         var _loc3_:Array = SpringSignInData.instance.getShowTask();
         _loc1_ = 0;
         while(_loc1_ < 2)
         {
            if(_loc1_ < _loc3_.length)
            {
               m_vecItems[_loc1_].updateItemData(_loc3_[_loc1_]);
            }
            else
            {
               m_vecItems[_loc1_].updateItemData(null);
            }
            _loc1_++;
         }
         if(_loc3_.length == 0)
         {
            m_panelTaskComp.updateComp(true);
            return;
         }
         m_panelTaskComp.updateComp(false);
      }
      
      private function onClick(param1:MouseEvent) : void
      {
         PromptControl.getInstance().debugText("打开兑换面板 ");
      }
   }
}

