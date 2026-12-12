package ui.backpack
{
   import cfg.Global;
   import data.propData.PropBaseData;
   import event.GameEvent;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.events.TextEvent;
   import flash.text.TextField;
   import newFunc.mentalMethod.MentslMethodGuideControl;
   import ui.PopUpControl;
   import ui.commonComponent.CommonWindow;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import utils.LinkUtils;
   
   public class GetWayPanel extends CommonWindow
   {
      
      private var m_txtMsg:F_label;
      
      private var m_btnOK:F_button;
      
      private var m_wayVec:Vector.<TextField>;
      
      private var m_pd:PropBaseData;
      
      public var showEnough:Boolean;
      
      public function GetWayPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc2_:TextField = null;
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_mainView.y = 220;
         m_mainView.x = 455;
         m_btnOK = new F_button(m_mainView["fla_btnOK"] as SimpleButton);
         m_btnOK.addEventListener("click",clickOK);
         m_txtMsg = new F_label(m_mainView["fla_txtMsg"] as TextField);
         m_wayVec = new Vector.<TextField>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            _loc2_ = m_mainView["fla_txtWay" + _loc1_];
            m_wayVec.push(_loc2_);
            _loc2_.addEventListener("link",onLink);
            _loc1_++;
         }
         this.update(this.m_pd);
      }
      
      private function onLink(param1:TextEvent) : void
      {
         var _loc3_:String = param1.text;
         var _loc2_:Array = _loc3_.split("_");
         if(int(_loc2_[1] != 101))
         {
            PopUpControl.closeAllPopUpPanel();
         }
         else
         {
            hide();
         }
         LinkUtils.gotoTask(int(_loc2_[0]),int(_loc2_[1]),this.m_pd.itemId);
      }
      
      private function clickOK(param1:MouseEvent) : void
      {
         hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "GetWayUI_Res";
         mainViewClass = "GetWay_UI_Mc";
      }
      
      public function update(param1:PropBaseData) : void
      {
         var _loc3_:Array = null;
         var _loc4_:TextField = null;
         var _loc2_:int = 0;
         this.m_pd = param1;
         if(m_mainView)
         {
            _loc2_ = 0;
            while(_loc2_ < this.m_wayVec.length)
            {
               _loc3_ = this.m_pd.getWayParam[_loc2_];
               _loc4_ = this.m_wayVec[_loc2_];
               _loc4_.visible = false;
               if(_loc3_)
               {
                  _loc4_.htmlText = "<u><a href=\'event:" + _loc3_[0] + "_" + _loc3_[1] + "\'>" + _loc3_[2] + "</a></u>";
                  _loc4_.visible = true;
               }
               _loc2_++;
            }
            if(showEnough)
            {
               m_txtMsg.htmlText = "想获得更多<font color=\'#ff0000\'>" + param1.name + "</font>，可以通过以下途径获取得到哦";
            }
            else
            {
               m_txtMsg.htmlText = "当前的<font color=\'#ff0000\'>" + param1.name + "</font>数量不足，你可以通过以下途径获取得到哦";
            }
         }
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         if(MentslMethodGuideControl.isInGuide)
         {
            Global.g_LocalEvents.dispatchEvent(new GameEvent("Click_Orbment_Panel"));
         }
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
      }
   }
}

