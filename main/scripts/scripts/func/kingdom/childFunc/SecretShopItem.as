package func.kingdom.childFunc
{
   import cfg.Global;
   import flash.display.DisplayObjectContainer;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.kingdom.other.OtherKingdomData;
   import func.secretShop.SecretShopControl;
   import uiComponent.myInterface.AbsChildFunction;
   import wx.core.UIComponent;
   
   public class SecretShopItem extends AbsChildFunction
   {
      
      private var m_mcContent:MovieClip;
      
      private var m_curData:OtherKingdomData;
      
      public function SecretShopItem()
      {
         super();
      }
      
      override public function get resourceArr() : Array
      {
         return ["KingdomStuff"];
      }
      
      override public function update(param1:Object) : void
      {
         trace("update");
         if(m_mcContent == null)
         {
            return;
         }
         if(SecretShopControl.getInstance().funcData.isOpen)
         {
            m_mcContent.visible = true;
         }
         else
         {
            m_mcContent.visible = false;
         }
      }
      
      override public function createChildren(param1:DisplayObjectContainer) : void
      {
         m_mcContent = Global.g_ResourcesManager.getResForDisObj("KingdomStuff_SecretShop_Mc") as MovieClip;
         if(m_mcContent)
         {
            m_mcContent.x = 8;
            m_mcContent.y = 294;
            (param1 as MovieClip).addChild(m_mcContent);
            m_mcContent.buttonMode = true;
            m_mcContent.visible = false;
            m_mcContent.addEventListener("click",onClick);
         }
      }
      
      override public function pushMovingObject(param1:UIComponent) : void
      {
         super.pushMovingObject(param1);
         param1.pushMovingObject(m_mcContent);
      }
      
      protected function onClick(param1:MouseEvent) : void
      {
         SecretShopControl.getInstance().openMainPanel();
      }
   }
}

