package func.handBook.ui.soulInfo
{
   import cfg.constCFG;
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.GameData;
   import data.SoulAvatarData;
   import data.propData.PropBaseData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.handBook.HandBookModule;
   import func.handBook.ui.soulCollect.HandBookCollectData;
   import ui.soul.soulForce.ElementIcon;
   import uiComponent.button.F_button;
   import uiComponent.grid.F_absGrid;
   import uiComponent.text.F_label;
   import utils.ColorTool;
   
   public class HandBookSoulInfoAvatar
   {
      
      private var m_content:MovieClip;
      
      private var m_data:HandBookCollectData;
      
      private var m_mcIcon:F_absGrid;
      
      private var m_mcShining:MovieClip;
      
      private var m_btnChallenge:F_button;
      
      private var m_txtSoulName:F_label;
      
      private var m_mcSoulHolder:MovieClip;
      
      private var m_mcElementIconHolder:MovieClip;
      
      private var m_mcElementIconHolder1:MovieClip;
      
      private var m_mcQualityIconHolder:MovieClip;
      
      private var m_mcNotOwn:MovieClip;
      
      private var m_avatar:ResetBitmap;
      
      private var m_ElementIcon:ElementIcon;
      
      private var m_ElementIcon1:ElementIcon;
      
      private var m_QualityIcon:ResetBitmap;
      
      public function HandBookSoulInfoAvatar(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         m_mcIcon = new F_absGrid(0,m_content["fla_mcSoulItemGrid"] as MovieClip);
         m_mcShining = m_content["fla_mcShining"] as MovieClip;
         m_mcShining.mouseChildren = false;
         m_mcShining.mouseEnabled = false;
         m_btnChallenge = new F_button(m_content["fla_btnChallenge"] as SimpleButton);
         m_btnChallenge.addEventListener("click",onChoose);
         m_txtSoulName = new F_label(m_content["fla_txtName"] as TextField);
         m_avatar = new ResetBitmap();
         m_mcSoulHolder = m_content["fla_mcSoulHolder"] as MovieClip;
         m_mcSoulHolder.addChild(m_avatar);
         m_mcElementIconHolder = m_content["fla_mcElementIconHolder"] as MovieClip;
         m_ElementIcon = new ElementIcon();
         m_mcElementIconHolder.addChild(m_ElementIcon);
         m_mcElementIconHolder1 = m_content["fla_mcElementIconHolder1"] as MovieClip;
         m_ElementIcon1 = new ElementIcon();
         m_mcElementIconHolder1.addChild(m_ElementIcon1);
         m_mcQualityIconHolder = m_content["fla_mcQualityIconHolder"] as MovieClip;
         m_QualityIcon = new ResetBitmap();
         m_mcQualityIconHolder.addChild(m_QualityIcon);
         m_mcNotOwn = m_content["fla_mcNotOwn"] as MovieClip;
      }
      
      private function onChoose(param1:MouseEvent) : void
      {
         if(m_data)
         {
            HandBookModule.getInstance().ChooseSoulFromAllGoods(m_data.itemId);
         }
      }
      
      public function refresh(param1:HandBookCollectData) : void
      {
         m_data = param1;
         var _loc2_:PropBaseData = GameData.g_goodsList.getItem(m_data.specId);
         if(_loc2_)
         {
            m_mcIcon.addOrUpdateIcon(_loc2_);
            m_mcShining.visible = true;
            m_mcSoulHolder.filters = [];
            m_QualityIcon.getBitmapDataByStr(constCFG.getQualityIcon(_loc2_));
            m_ElementIcon.update(_loc2_,1);
            if(_loc2_.getExtendAbilityIndexSecond() != 0)
            {
               m_ElementIcon1.update(_loc2_,2);
               m_ElementIcon1.visible = true;
            }
            else
            {
               m_ElementIcon1.update(null);
               m_ElementIcon1.visible = false;
            }
            m_mcNotOwn.visible = false;
         }
         else
         {
            m_mcIcon.addOrUpdateIcon(null);
            m_mcShining.visible = false;
            m_mcSoulHolder.filters = ColorTool.FILTER_GREY_COLOR;
            m_QualityIcon.bitmapData = null;
            m_ElementIcon.update(null);
            m_ElementIcon1.update(null);
            m_ElementIcon1.visible = false;
            m_mcNotOwn.visible = true;
         }
         var _loc3_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(param1.ball.avatarResId);
         m_txtSoulName.text = _loc3_.name;
         if(param1.ball.soulSkinItem > 0)
         {
            m_avatar.getBitmapDataByStr(_loc3_.bodyName + "_" + param1.ball.soulSkinItem);
            m_avatar.x = _loc3_.bodyX;
            m_avatar.y = _loc3_.bodyY;
         }
         else
         {
            m_avatar.getBitmapDataByStr(_loc3_.bodyName);
            m_avatar.x = _loc3_.bodyX;
            m_avatar.y = _loc3_.bodyY;
         }
      }
   }
}

