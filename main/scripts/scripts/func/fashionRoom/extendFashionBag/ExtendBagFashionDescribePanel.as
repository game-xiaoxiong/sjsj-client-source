package func.fashionRoom.extendFashionBag
{
   import cfg.Global;
   import control.mall.MallData;
   import control.mall.MallDataControl;
   import data.GameData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import ui.shop.ShopControl;
   import uiComponent.button.F_button;
   import uiComponent.window.F_window;
   
   public class ExtendBagFashionDescribePanel extends F_window
   {
      
      private var m_btnConfirm:SimpleButton;
      
      private var m_btnBuy:F_button;
      
      public function ExtendBagFashionDescribePanel(param1:MovieClip = null)
      {
         super(param1);
      }
      
      override protected function initialize() : void
      {
         super.initialize();
         hasMask = true;
         m_barType = 2;
         m_resourceList = ["ExtendBackPack"];
      }
      
      override public function show() : void
      {
         super.show();
         this.x = 307;
         this.y = 144;
         if(!m_loadCompleted)
         {
            return;
         }
      }
      
      override protected function createChildren() : void
      {
         m_mainView = Global.g_ResourcesManager.getResForDisObj("Fla_ExtendFashionBackPack_LevelUp_Mc") as MovieClip;
         initName();
         super.createChildren();
      }
      
      private function initName() : void
      {
         m_btnConfirm = m_mainView["fla_btnConfirm"] as SimpleButton;
         m_btnConfirm.addEventListener("click",onConfirm);
         m_btnBuy = new F_button(m_mainView["fla_btnBuy"] as SimpleButton);
         m_btnBuy.addEventListener("click",onBuy);
      }
      
      private function onConfirm(param1:MouseEvent) : void
      {
         this.windowClose();
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         var _loc2_:MallData = null;
         _loc2_ = MallDataControl.getInstance().getMallDataByIdAndMoney(81,3);
         var _loc3_:PropBaseData = GameData.g_propList.getProp(_loc2_.prop.itemId);
         ShopControl.getInstance().openBuyWindow(_loc3_,2,0,_loc2_,true);
      }
   }
}

