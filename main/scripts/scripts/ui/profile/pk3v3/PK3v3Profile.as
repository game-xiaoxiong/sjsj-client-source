package ui.profile.pk3v3
{
   import control.load.ResetBitmap;
   import data.IroleData;
   import data.PlayerData;
   import flash.display.Bitmap;
   import flash.text.TextField;
   import ui.base.UIFactory;
   import ui.profile.PlayerAvater;
   import utils.ColorTool;
   import utils.TextFieldUtil;
   import wx.core.UIComponent;
   
   public class PK3v3Profile extends UIComponent
   {
      
      protected var m_HpMpView:PK3v3HpMp;
      
      protected var m_avatar:ResetBitmap;
      
      protected var m_acatarBezel:Bitmap;
      
      protected var m_nameText:TextField;
      
      protected var m_HpText:TextField;
      
      protected var m_roleData:IroleData;
      
      protected var m_buffList:Array;
      
      protected var m_isMinus:Boolean;
      
      protected var m_align:int = 1;
      
      protected var m_isLeft:Boolean;
      
      public function PK3v3Profile(param1:Boolean)
      {
         m_isLeft = param1;
         super();
         mouseChildren = false;
         mouseEnabled = false;
      }
      
      protected function set align(param1:int) : void
      {
         if(param1 == -1)
         {
            m_HpMpView.scaleX = -1;
            m_align = -1;
            invalidateDisplayList();
         }
      }
      
      override protected function createChildren() : void
      {
         super.createChildren();
         m_HpMpView = new PK3v3HpMp();
         m_acatarBezel = UIFactory.getBitmap("SJ_PKView_AvatarBezel");
         m_nameText = TextFieldUtil.getCenterTextField(16777215,13);
         m_HpText = TextFieldUtil.getCenterTextField(16777215,18);
         m_avatar = new ResetBitmap();
         addElement(m_HpMpView);
         addElement(m_nameText);
         addElement(m_HpText);
         addElement(m_avatar);
         if(m_isLeft)
         {
            this.align = -1;
         }
      }
      
      override protected function updateDisplayList(param1:Number, param2:Number) : void
      {
         super.updateDisplayList(param1,param2);
         m_acatarBezel.x = (273 + m_acatarBezel.width / 2) * m_align - m_acatarBezel.width / 2;
         m_acatarBezel.y = 1;
         m_avatar.scaleX = m_align * -1;
         if(m_align == 1)
         {
            m_avatar.x = m_acatarBezel.x + 62;
         }
         else
         {
            m_avatar.x = m_acatarBezel.x + 10;
         }
         m_avatar.y = m_acatarBezel.y + 10;
         m_nameText.y = 7;
         m_nameText.x = 235 * m_align;
         m_HpText.y = 27;
         m_HpText.x = 155 * m_align;
      }
      
      public function update(param1:IroleData) : void
      {
         if(!param1)
         {
            return;
         }
         if(m_roleData != param1)
         {
            m_roleData = param1;
            if(!(m_roleData is PlayerData))
            {
               m_nameText.text = m_roleData.name;
               m_nameText.filters = ColorTool.BLACK_BORDER;
            }
            m_isMinus = false;
         }
         else
         {
            m_isMinus = true;
         }
         this.updateImg();
         m_HpText.text = m_roleData.HP + "/" + m_roleData.maxHP;
         m_HpMpView.updateHp(m_roleData.HP,m_roleData.maxHP,m_isMinus);
      }
      
      private function updateImg() : void
      {
         var _loc1_:String = PlayerAvater.getSmallAvater(m_roleData);
         if(_loc1_ != m_avatar.resName)
         {
            m_avatar.getBitmapDataByStr(_loc1_);
         }
      }
   }
}

