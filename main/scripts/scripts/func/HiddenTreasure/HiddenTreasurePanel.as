package func.HiddenTreasure
{
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.propData.PropBaseData;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import ui.adventure.AdventureMapContorl;
   import ui.commonComponent.CommonWindow;
   import ui.shop.ShopControl;
   
   public class HiddenTreasurePanel extends CommonWindow
   {
      
      private var m_gunziEffVec:Vector.<HiddenTreasureItem>;
      
      private var m_btnBuy:SimpleButton;
      
      private var m_btnGo:SimpleButton;
      
      private var m_txtNums:TextField;
      
      public function HiddenTreasurePanel()
      {
         super();
      }
      
      override protected function abs_initChildrenName() : void
      {
         var _loc1_:int = 0;
         super.abs_initChildrenName();
         m_btnBuy = m_mainView["fla_btnBuy"] as SimpleButton;
         m_btnBuy.addEventListener("click",onBuyClick);
         m_btnGo = m_mainView["fla_btnGo"] as SimpleButton;
         m_btnGo.addEventListener("click",onGoClick);
         m_gunziEffVec = new Vector.<HiddenTreasureItem>();
         _loc1_ = 1;
         while(_loc1_ <= 3)
         {
            m_gunziEffVec.push(new HiddenTreasureItem(m_mainView["fla_mcItem" + _loc1_],_loc1_));
            _loc1_++;
         }
         m_txtNums = m_mainView["fla_txtNums"];
      }
      
      private function onBuyClick(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataById(30461);
         var _loc3_:PropBaseData = _loc2_.prop;
         ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
      }
      
      private function onGoClick(param1:MouseEvent) : void
      {
         AdventureMapContorl.getInstance().openToPass(181162);
         this.hide();
      }
      
      override protected function abs_initClassName() : void
      {
         super.abs_initClassName();
         resourceName = "HiddenTreasure";
         mainViewClass = "HiddenTreasurePanel";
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
      
      public function update() : void
      {
         var _loc1_:int = 0;
         if(!m_mainView)
         {
            return;
         }
         m_txtNums.text = HiddenTreasureControl.getInstance().nums;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            m_gunziEffVec[_loc1_].update();
            _loc1_++;
         }
      }
   }
}

