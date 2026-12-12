package func.adventureContract
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.tiangou.TiangouModule;
   import ui.commonComponent.CommonWindow;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class AdventureContractPanel extends CommonWindow
   {
      
      private var m_pointVec:Vector.<PointItem>;
      
      private var m_lineVec:Vector.<MovieClip>;
      
      private var m_taskVec:Vector.<TaskItem>;
      
      private var m_txtDate:F_label;
      
      private var m_txtScore:F_label;
      
      private var m_mcBg:MovieClip;
      
      private var m_btnAdd:F_button;
      
      public function AdventureContractPanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_pointVec = new Vector.<PointItem>();
         m_lineVec = new Vector.<MovieClip>();
         m_taskVec = new Vector.<TaskItem>();
         _loc1_ = 0;
         while(_loc1_ < 12)
         {
            m_pointVec.push(new PointItem(m_mainView["fla_mcPoint" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
            m_lineVec.push(m_mainView["fla_mcLine" + _loc1_] as MovieClip);
            m_lineVec[_loc1_].gotoAndStop(1);
            if(_loc1_ < 5)
            {
               m_taskVec.push(new TaskItem(m_mainView["fla_mcTask" + (_loc1_ + 1)] as MovieClip,_loc1_ + 1));
            }
            _loc1_++;
         }
         m_txtDate = new F_label(m_mainView["fla_textTime"] as TextField);
         m_txtDate.text = AdventureContractControl.getInstance().getDaystr();
         m_txtScore = new F_label(m_mainView["fla_textScore"] as TextField);
         m_mcBg = m_mainView["fla_mcBg"];
         TiangouModule.skyChange.pushMainViewBackGround(m_mainView["fla_mcBg"]);
         m_btnAdd = new F_button(m_mainView["fla_btnAdd"] as SimpleButton);
         m_btnAdd.addEventListener("click",onBuy);
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataByIndex(1613);
         ShopControl.getInstance().openBuyWindow(_loc2_.prop,2,0,_loc2_,true);
      }
      
      public function update() : void
      {
         var _loc4_:int = 0;
         var _loc1_:Array = null;
         var _loc3_:int = 0;
         var _loc2_:Array = null;
         _loc4_ = 0;
         while(_loc4_ < 12)
         {
            _loc1_ = AdventureContractControl.getInstance().g_rewardArr;
            if(_loc1_ != null)
            {
               m_pointVec[_loc4_].update(_loc1_[_loc4_]);
            }
            m_lineVec[_loc4_].gotoAndStop(1);
            _loc3_ = AdventureContractControl.getInstance().getMaxProgress();
            if(_loc3_ >= _loc4_ + 1)
            {
               m_lineVec[_loc4_].gotoAndStop(2);
            }
            if(_loc4_ < 5)
            {
               _loc2_ = AdventureContractControl.getInstance().g_taskArr;
               if(_loc2_ != null)
               {
                  m_taskVec[_loc4_].update(_loc2_[_loc4_]);
               }
            }
            _loc4_++;
         }
         m_txtScore.text = AdventureContractControl.getInstance().m_score;
         m_mcBg.gotoAndStop(AdventureContractControl.getInstance().layerState);
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "AdventureAContractPanel";
         mainViewClass = "SJ_AdventureContract_Main";
      }
      
      override protected function updateWhenFirstShow() : void
      {
         super.updateWhenFirstShow();
      }
      
      override public function hide() : void
      {
         super.hide();
      }
      
      override protected function updateWhenMainDataChange() : void
      {
         super.updateWhenMainDataChange();
         update();
      }
      
      override protected function updateWhenShow() : void
      {
         super.updateWhenShow();
         update();
      }
   }
}

