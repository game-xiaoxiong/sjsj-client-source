package func.orbment
{
   import data.soul.SoulModel;
   import data.soul.SoulSlotData;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mallActivity.orbmentQuickBuy.MallOrbmentControl;
   import uiComponent.button.F_button;
   import uiComponent.text.F_label;
   
   public class OrbmentHoleView
   {
      
      private var m_content:MovieClip;
      
      private var m_btnLevelUp:F_button;
      
      private var m_btnOpen:F_button;
      
      private var m_textDescribe:F_label;
      
      private var m_mcSepithCountVec:Vector.<OneSepithItem>;
      
      private var m_mcAstrolabe:OrbmentAstrolabeItem;
      
      private var m_btnBuy:F_button;
      
      public function OrbmentHoleView(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_btnLevelUp = new F_button(m_content["fla_btnLevelUp"] as SimpleButton);
         m_btnOpen = new F_button(m_content["fla_btnOpen"] as SimpleButton);
         m_mcAstrolabe = new OrbmentAstrolabeItem(m_content["fla_mcAstrolabe"] as MovieClip,2);
         m_textDescribe = new F_label(m_content["fla_textDescribe"] as TextField);
         m_mcSepithCountVec = new Vector.<OneSepithItem>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_mcSepithCountVec.push(new OneSepithItem(m_content["fla_mcSepithCount" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_btnBuy = new F_button(m_content["fla_btnBuy"]);
         m_btnLevelUp.addEventListener("click",onLevelUp);
         m_btnOpen.addEventListener("click",onLevelUp);
         m_btnBuy.addEventListener("click",onBuy);
      }
      
      public function refresh() : void
      {
         var _loc8_:int = 0;
         var _loc10_:SoulSlotData = null;
         var _loc5_:OneOrbmentSlot = null;
         var _loc3_:int = 0;
         var _loc6_:Array = null;
         var _loc4_:Object = null;
         var _loc11_:String = null;
         if(OrbmentModule.getInstance().panelData.currentShowType != 3)
         {
            this.m_content.visible = false;
            return;
         }
         this.m_content.visible = true;
         this.m_mcAstrolabe.refresh();
         var _loc1_:int = 0;
         var _loc9_:String = "<font color=\'#ffffff\'>";
         var _loc7_:String = "<font color=\'#ff0000\'>";
         var _loc2_:String = "</font>";
         if(OrbmentModule.getInstance().selectedSlot != 0)
         {
            _loc8_ = OrbmentModule.getInstance().checkCanLevelUp();
            _loc10_ = SoulModel.getInstance().getSoul(OrbmentModule.getInstance().panelData.slotId);
            _loc5_ = OrbmentSoulLineConfig.getInstance().getSlotData(_loc10_.ball.itemId,OrbmentModule.getInstance().selectedSlot);
            _loc3_ = int(_loc10_.ball.getSlotLevel(OrbmentModule.getInstance().selectedSlot));
            _loc6_ = OrbmentSoulLineConfig.getInstance().getSoulLevelUpCostByLinkOrder(_loc5_.linkOrder,_loc3_ + 1);
            _loc1_ = 0;
            for each(_loc4_ in _loc6_)
            {
               this.m_mcSepithCountVec[_loc1_].resetData(_loc4_.id,_loc4_.count);
               this.m_mcSepithCountVec[_loc1_].visible = true;
               _loc1_++;
            }
            _loc1_;
            while(_loc1_ < 8)
            {
               this.m_mcSepithCountVec[_loc1_].visible = false;
               _loc1_++;
            }
            if(_loc3_ == 0)
            {
               this.m_btnOpen.enabled = true;
               this.m_btnOpen.visible = true;
               m_btnLevelUp.visible = false;
            }
            else if(_loc3_ < 5)
            {
               this.m_btnOpen.visible = false;
               m_btnLevelUp.enabled = true;
               m_btnLevelUp.visible = true;
            }
            else
            {
               this.m_btnOpen.enabled = false;
               this.m_btnOpen.visible = false;
               m_btnLevelUp.enabled = false;
               m_btnLevelUp.visible = true;
            }
            if(_loc8_ == 0)
            {
               if(_loc3_ == 0)
               {
                  _loc11_ = _loc9_ + "当前插槽可进行开封，开封后可插入1级星魂石" + _loc2_;
               }
               else if(_loc3_ < 5)
               {
                  _loc11_ = _loc9_ + "当前插槽可强化至" + (_loc3_ + 1) + "级，强化后可插入" + (_loc3_ + 1) + "级星魂石" + _loc2_;
               }
               else
               {
                  _loc11_ = _loc9_ + "当前插槽已强化至最高级，无法继续强化" + _loc2_;
               }
            }
            else
            {
               switch(_loc8_ - 1)
               {
                  case 0:
                     _loc11_ = _loc7_ + "还没有选择插槽" + _loc2_;
                     break;
                  case 1:
                     _loc11_ = _loc7_ + "没有选择武魂" + _loc2_;
                     break;
                  case 2:
                     _loc11_ = _loc7_ + "武魂的星魂信息未获得" + _loc2_;
                     break;
                  case 3:
                     _loc11_ = _loc7_ + "铜币不足" + _loc2_;
                     break;
                  case 4:
                     _loc11_ = _loc7_ + "星魂碎片不足" + _loc2_;
                     break;
                  case 5:
                     _loc11_ = _loc9_ + "武魂等级需要达到" + _loc7_ + _loc5_.openLevel + _loc2_ + "级" + _loc2_;
                     break;
                  case 6:
                     _loc11_ = _loc7_ + "前置插槽未开,请先开封前一个插槽" + _loc2_;
                     this.m_btnOpen.enabled = false;
                     m_btnLevelUp.enabled = false;
                     break;
                  default:
                     _loc11_ = _loc7_ + "未知错误，无法升级" + _loc2_;
               }
            }
            this.m_textDescribe.htmlText = _loc11_;
         }
         else
         {
            m_textDescribe.htmlText = _loc7_ + "请选择需要强化的插槽" + _loc2_;
            m_btnLevelUp.enabled = false;
            m_btnOpen.enabled = false;
            _loc1_ = 0;
            while(_loc1_ < 8)
            {
               this.m_mcSepithCountVec[_loc1_].visible = false;
               _loc1_++;
            }
         }
      }
      
      public function onLevelUp(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().requestLevelUp();
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         MallOrbmentControl.getInstance().openPanel();
      }
   }
}

