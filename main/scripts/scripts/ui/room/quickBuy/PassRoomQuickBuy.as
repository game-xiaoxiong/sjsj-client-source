package ui.room.quickBuy
{
   import cfg.Global;
   import control.MoneyControl;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class PassRoomQuickBuy extends UIComponent
   {
      
      private const ITEM_NUM:int = 6;
      
      private var m_content:MovieClip;
      
      private var m_textMoney:F_label;
      
      private var m_textBindMoney:F_label;
      
      private var m_textGold:F_label;
      
      private var m_textBindGold:F_label;
      
      private var m_quickBuyVec:Vector.<PassRoomQuickBuyItem>;
      
      public function PassRoomQuickBuy()
      {
         super();
      }
      
      override protected function createChildren() : void
      {
         var _loc2_:PassRoomQuickBuyItem = null;
         var _loc1_:int = 0;
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_RoomQuickBuy_Mc") as MovieClip;
         this.addChild(m_content);
         this.m_textMoney = new F_label(m_content["fla_textMoney"] as TextField);
         this.m_textBindMoney = new F_label(m_content["fla_textBindMoney"] as TextField);
         this.m_textGold = new F_label(m_content["fla_textGold"] as TextField);
         this.m_textBindGold = new F_label(m_content["fla_textBindGold"] as TextField);
         m_quickBuyVec = new Vector.<PassRoomQuickBuyItem>();
         _loc1_ = 0;
         while(_loc1_ < 6)
         {
            _loc2_ = new PassRoomQuickBuyItem(m_content["fla_mcQuickBuyItem" + _loc1_] as MovieClip,_loc1_);
            m_quickBuyVec.push(_loc2_);
            _loc1_++;
         }
      }
      
      public function addInit() : void
      {
         onUpdateMoney();
         Global.g_LocalEvents.addEventListener("updateGameMoney",onUpdateMoney);
      }
      
      public function removeInit() : void
      {
         Global.g_LocalEvents.removeEventListener("updateGameMoney",onUpdateMoney);
      }
      
      private function onUpdateMoney(param1:LocalEvent = null) : void
      {
         this.m_textMoney.text = MoneyControl.getInstance().getFormatSycee();
         this.m_textBindMoney.text = MoneyControl.getInstance().getFormatStore();
         this.m_textGold.text = MoneyControl.getInstance().getFormatGold();
         this.m_textBindGold.text = MoneyControl.getInstance().getFormatTael();
      }
   }
}

