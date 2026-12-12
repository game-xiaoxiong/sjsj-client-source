package ui.backpack
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import data.GameData;
   import data.vip.VipEvent;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   import uiComponent.window.F_window;
   
   public class EnergyUsePanel extends F_window implements ITween
   {
      
      private var m_slotList:Vector.<EnergyItemRenderer>;
      
      private var m_propList:Array = [12029,12030,12031,12032,12033,18283];
      
      private var m_barEff:MovieClip;
      
      private var m_expBar:MovieClip;
      
      private var m_text:F_label;
      
      private var m_buyBtn:F_button;
      
      private var m_gainGPBtn:F_button;
      
      private var m_buyView:EnergyBuyPanel;
      
      public function EnergyUsePanel()
      {
         super();
         hasMask = true;
      }
      
      override protected function createChildren() : void
      {
         var _loc2_:int = 0;
         var _loc1_:String = null;
         var _loc3_:EnergyItemRenderer = null;
         m_mainView = Global.g_ResourcesManager.getResForDisObj("SJ_Energy_QuickUsePanel") as MovieClip;
         m_slotList = new Vector.<EnergyItemRenderer>();
         _loc2_ = 1;
         while(_loc2_ <= 6)
         {
            _loc1_ = "fla_mcUseSlot" + _loc2_.toString();
            _loc3_ = new EnergyItemRenderer(m_mainView[_loc1_]);
            m_slotList.push(_loc3_);
            this.pushMovingObject(m_mainView[_loc1_]);
            if(_loc2_ <= 5)
            {
               _loc1_ = "fla_mcBuySlot" + _loc2_.toString();
               this.pushMovingObject(m_mainView[_loc1_]);
            }
            _loc2_++;
         }
         m_expBar = m_mainView["fla_mcExpBar"];
         m_barEff = m_mainView["fla_mcBarEff"];
         m_text = new F_label(m_mainView["fla_texExp"]);
         m_gainGPBtn = new F_button(m_mainView["fla_mcGainGP"]);
         if(GameData.me.vipStatus == 1)
         {
            m_gainGPBtn.visible = false;
         }
         m_expBar.gotoAndStop(1);
         m_barEff.gotoAndStop(1);
         m_barEff.visible = false;
         m_buyView = new EnergyBuyPanel(m_mainView);
         super.createChildren();
      }
      
      public function openInit() : void
      {
         TweenControl.getInstance().addTween(this);
         Global.g_LocalEvents.addEventListener("NOW_EXP_CHANGED",updateExp);
         Global.g_LocalEvents.addEventListener("updatePackNum",onItemNumChanged);
         m_gainGPBtn.addEventListener("click",onClickGainGP);
         onItemNumChanged();
         updateExp();
         m_buyView.openInit();
      }
      
      private function onClickGainGP(param1:MouseEvent) : void
      {
         Global.g_LocalEvents.dispatchEvent(new VipEvent("TO_BECOME_GP_EVENT"));
      }
      
      private function onItemNumChanged(param1:LocalEvent = null) : void
      {
         var _loc3_:EnergyItemRenderer = null;
         var _loc2_:int = 0;
         _loc2_ = 0;
         while(_loc2_ < m_slotList.length)
         {
            _loc3_ = m_slotList[_loc2_];
            _loc3_.updateCurHeapNum(m_propList[_loc2_]);
            _loc2_++;
         }
      }
      
      private function updateExp(param1:LocalEvent = null) : void
      {
         var _loc3_:int = int(GameData.me.nowExp);
         var _loc2_:int = int(GameData.me.maxExp);
         if(_loc3_ > _loc2_)
         {
            _loc3_ = _loc2_;
         }
         m_expBar.gotoAndStop(int(_loc3_ * 100 / _loc2_));
         m_text.text = _loc3_ + "/" + _loc2_;
         if(_loc3_ == _loc2_)
         {
            m_barEff.visible = true;
            m_barEff.play();
         }
         else
         {
            m_barEff.visible = false;
            m_barEff.stop();
         }
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
         var _loc2_:EnergyItemRenderer = null;
         for each(_loc2_ in m_slotList)
         {
            _loc2_.refresh(param1);
         }
      }
      
      override public function windowClose() : void
      {
         EnergyUseControl.getInstance().closePanel();
      }
      
      override public function destroy() : void
      {
         var _loc1_:EnergyItemRenderer = null;
         super.destroy();
         for each(_loc1_ in m_slotList)
         {
            _loc1_.destroy();
         }
         m_gainGPBtn.removeEventListener("click",onClickGainGP);
         m_buyView.destroy();
         TweenControl.getInstance().removeTween(this);
         Global.g_LocalEvents.removeEventListener("NOW_EXP_CHANGED",updateExp);
         Global.g_LocalEvents.removeEventListener("updatePackNum",onItemNumChanged);
      }
   }
}

