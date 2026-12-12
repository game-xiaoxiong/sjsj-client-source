package func.handBook.ui.soulLog
{
   import control.data.DataSoulAvatarControl;
   import control.load.ResetBitmap;
   import data.SoulAvatarData;
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import func.handBook.HandBookModule;
   import ui.properties.TypeSetting;
   import uiComponent.tip.F_itemTip;
   import utils.ColorTool;
   
   public class SoulHeadItem
   {
      
      private var m_content:MovieClip;
      
      private var m_index:int;
      
      private var m_mcLock:MovieClip;
      
      private var m_mcAvatarHolder:MovieClip;
      
      private var m_soulAvatar:ResetBitmap;
      
      private var m_mcBackGround:MovieClip;
      
      private var m_page:int = 0;
      
      private var m_soulId:int;
      
      private var m_sectId:int;
      
      private var m_mcRed:MovieClip;
      
      private var m_tip:F_itemTip;
      
      public function SoulHeadItem(param1:MovieClip, param2:int, param3:int = 0)
      {
         super();
         this.m_content = param1;
         this.m_index = param2;
         this.m_page = param3;
         this.m_mcLock = this.m_content["fla_mcLock"];
         this.m_mcLock.visible = m_page == 0;
         this.m_mcBackGround = this.m_content["fla_mcGridBackGround"];
         this.m_mcBackGround.gotoAndStop(1);
         this.m_mcAvatarHolder = this.m_content["fla_mcAvatarHolder"] as MovieClip;
         m_soulAvatar = new ResetBitmap();
         this.m_mcAvatarHolder.addChild(this.m_soulAvatar);
         this.m_content.buttonMode = true;
         m_mcRed = this.m_content["fla_mcRed"];
         if(m_mcRed)
         {
            m_mcRed.visible = false;
            m_mcRed.mouseChildren = false;
            m_mcRed.mouseEnabled = false;
         }
         this.m_content.addEventListener("click",mouseClick);
         this.m_tip = new F_itemTip(this.m_content);
      }
      
      private function mouseClick(param1:MouseEvent) : void
      {
         if(m_page == 1)
         {
            HandBookModule.getInstance().forceSelectSoul(this.m_soulId);
         }
         else if(m_page == 0)
         {
            HandBookModule.getInstance().openSecSoulChoosePanel(this.m_soulId);
         }
      }
      
      public function resetData(param1:int, param2:int) : void
      {
         var _loc7_:String = null;
         var _loc3_:SoulSectData = null;
         this.m_soulId = param1;
         this.m_sectId = param2;
         var _loc5_:SoulAvatarData = DataSoulAvatarControl.getInstance().getSoulAvata(param1);
         if(_loc5_)
         {
            m_soulAvatar.getBitmapDataByStr(_loc5_.smallCircleBattleAvatar,15);
         }
         m_soulAvatar.filters = null;
         var _loc6_:Boolean = Boolean(HandBookModule.getInstance().checkSoulActive(param1));
         _loc3_ = HandBookModule.getInstance().getSoulSectData(param1);
         if(!_loc6_)
         {
            this.m_soulAvatar.filters = ColorTool.FILTER_GREY_COLOR;
            this.m_tip.tipWidth = 130;
            if(m_page == 1)
            {
               m_tip.tipContent = _loc5_.name + "武魂\n\n" + "战力需提升至2200\n\n需前往流派谱进行激活";
            }
            else
            {
               m_tip.tipContent = _loc5_.name + "武魂\n\n" + "战力需提升至2200";
            }
         }
         else
         {
            this.m_tip.tipWidth = 100;
            _loc7_ = TypeSetting.nameQuality(_loc5_.name + "武魂",_loc3_.quality);
            _loc7_ = _loc7_ + "\n" + "风华值:+" + HandBookModule.SECT_POINT[_loc3_.quality];
            m_tip.tipContent = _loc7_;
         }
         this.m_mcLock.visible = !_loc6_;
         if(this.m_mcRed)
         {
            this.m_mcRed.visible = !_loc6_;
            if(!_loc6_)
            {
               this.m_mcRed.visible = this.m_page == 0 && HandBookModule.getInstance().checkSoulCanPut(param1);
            }
         }
         _loc3_ = HandBookModule.getInstance().getSoulSectData(this.m_soulId);
         var _loc4_:int = 1;
         if(_loc3_)
         {
            _loc4_ = _loc3_.quality;
         }
         this.m_mcBackGround.gotoAndStop(_loc4_);
      }
   }
}

