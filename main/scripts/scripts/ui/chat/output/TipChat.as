package ui.chat.output
{
   import cfg.Global;
   import control.load.IProxyMsg;
   import control.load.IResetResource;
   import data.propData.PropBaseData;
   import flash.display.Bitmap;
   import flash.display.BitmapData;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import render.tip.ViewTip;
   import ui.properties.TypeSetting;
   import ui.skin.CloseButtonSkin2;
   import utils.DataUtils;
   import wx.component.GraphicButton;
   
   public final class TipChat extends Sprite implements IResetResource
   {
      
      private var m_tip:ViewTip;
      
      private var m_data:PropBaseData;
      
      private var m_icon:Bitmap;
      
      private var m_closeButton:GraphicButton;
      
      public function TipChat()
      {
         super();
         init();
      }
      
      private function init() : void
      {
         m_tip = new ViewTip();
         m_tip.setStyleSheet(TypeSetting.getCSS());
         m_tip.setTextXY(null);
         addChild(m_tip);
         m_closeButton = new GraphicButton();
         m_closeButton.skin = CloseButtonSkin2;
         m_closeButton.buttonMode = true;
         m_closeButton.move(230 - m_closeButton.width - 2,2);
         m_closeButton.addEventListener("click",onButtonClick);
         addChild(m_closeButton);
      }
      
      public function update(param1:PropBaseData) : void
      {
         var _loc2_:Bitmap = null;
         var _loc3_:int = 0;
         if(m_data == param1)
         {
            return;
         }
         m_data = param1;
         m_tip.tipWidth = 230;
         m_tip.tipContent = DataUtils.getIconTipContent(m_data,true);
         updateIcon(m_data.icon);
         var _loc4_:Array = DataUtils.getIconTipImgs(param1);
         _loc4_.push(m_icon);
         m_tip.tipImgs2 = _loc4_;
         _loc3_ = 0;
         while(_loc3_ < _loc4_.length)
         {
            _loc2_ = _loc4_[_loc3_];
            _loc2_.x = 200 - 36 * (_loc4_.length - _loc3_);
            _loc2_.y = 10;
            _loc3_++;
         }
         x = 3;
         y = (560 - m_tip.height) / 2;
         Global.g_SceneManager.addChildToScene(this,9);
      }
      
      public function getTipData() : PropBaseData
      {
         return m_data;
      }
      
      private function updateIcon(param1:String) : void
      {
         var _loc2_:BitmapData = Global.g_ResourcesManager.getResForBitmap(param1,6,this);
         if(m_icon)
         {
            m_icon.bitmapData = _loc2_;
         }
         else
         {
            m_icon = new Bitmap(_loc2_);
            m_icon.x = 230 - m_icon.width - 30;
            m_icon.y = 10;
         }
      }
      
      public function resetResource(param1:IProxyMsg) : void
      {
         if(m_data)
         {
            updateIcon(m_data.icon);
         }
      }
      
      private function onButtonClick(param1:MouseEvent) : void
      {
         if(parent)
         {
            parent.removeChild(this);
         }
         m_tip.clear();
         m_data = null;
      }
      
      public function close() : void
      {
         if(parent)
         {
            parent.removeChild(this);
         }
         m_tip.clear();
         m_data = null;
      }
   }
}

