package func.orbment
{
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.text.TextField;
   import func.mallActivity.orbmentQuickBuy.MallOrbmentControl;
   import uiComponent.button.F_button;
   import uiComponent.button.F_tabBar;
   import uiComponent.text.F_label;
   import wx.events.ItemClickEvent;
   
   public class OrbmentSynthView
   {
      
      private static const SEPITH_ARR_COUNT:int = 8;
      
      private static const COST_COUNT:Array = [1000,2000,3000,4000,5000,6000,7000,2];
      
      private var m_content:MovieClip;
      
      private var m_btnAll:F_button;
      
      private var m_btnPageDown:F_button;
      
      private var m_btnPageUp:F_button;
      
      private var m_textPage:F_label;
      
      private var m_btnSynth:F_button;
      
      private var m_mcSchedule:MovieClip;
      
      private var m_mcStoneVec:Vector.<OneStoneItem>;
      
      private var m_mcSepithCountVec:Vector.<OneSepithItem>;
      
      private var m_stoneKindBar:F_tabBar;
      
      private var m_stoneInfo:StoneInfoItem;
      
      private var m_btnBuy:F_button;
      
      private var m_mcMessage:MovieClip;
      
      public function OrbmentSynthView(param1:MovieClip)
      {
         super();
         m_content = param1;
         initName();
         initListener();
      }
      
      private function initName() : void
      {
         var _loc1_:int = 0;
         m_btnAll = new F_button(m_content["fla_btnAll"] as SimpleButton);
         m_btnPageDown = new F_button(m_content["fla_btnPageDown"] as SimpleButton);
         m_btnPageUp = new F_button(m_content["fla_btnPageUp"] as SimpleButton);
         m_textPage = new F_label(m_content["fla_textPage"] as TextField);
         m_btnSynth = new F_button(m_content["fla_btnSynth"] as SimpleButton);
         m_mcSchedule = m_content["fla_mcSchedule"] as MovieClip;
         m_mcSchedule.gotoAndStop(1);
         m_stoneInfo = new StoneInfoItem(m_content["fla_mcStoneInfo"] as MovieClip);
         m_mcMessage = m_content["fla_mcMessage"] as MovieClip;
         m_btnBuy = new F_button(m_content["fla_btnBuy"]);
         m_mcStoneVec = new Vector.<OneStoneItem>();
         _loc1_ = 0;
         while(_loc1_ < 10)
         {
            m_mcStoneVec.push(new OneStoneItem(m_content["fla_mcStone" + _loc1_] as MovieClip));
            _loc1_++;
         }
         this.m_mcSepithCountVec = new Vector.<OneSepithItem>();
         _loc1_ = 0;
         while(_loc1_ < 8)
         {
            m_mcSepithCountVec.push(new OneSepithItem(m_content["fla_mcSepithCount" + _loc1_] as MovieClip));
            _loc1_++;
         }
         m_stoneKindBar = new F_tabBar();
         _loc1_ = 0;
         while(_loc1_ < 7)
         {
            this.m_stoneKindBar.pushSimpleBtn(m_content["fla_btnStoneKind" + _loc1_] as SimpleButton);
            _loc1_++;
         }
         m_stoneKindBar.addClickListener(onKindClick);
         m_btnAll.addEventListener("click",onAllClick);
         m_btnBuy.addEventListener("click",onBuy);
      }
      
      private function onKindClick(param1:ItemClickEvent) : void
      {
         OrbmentModule.getInstance().setSynthKind(param1.index);
      }
      
      private function onAllClick(param1:MouseEvent) : void
      {
         this.m_stoneKindBar.resetSelectedButton();
         OrbmentModule.getInstance().setSynthKind(0);
      }
      
      private function initListener() : void
      {
         this.m_btnPageDown.addEventListener("click",onPageDown);
         this.m_btnPageUp.addEventListener("click",onPageUp);
         m_btnSynth.addEventListener("click",onSynth);
      }
      
      private function onPageDown(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().synthPageChange(-1);
      }
      
      private function onPageUp(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().synthPageChange(1);
      }
      
      private function onSynth(param1:MouseEvent) : void
      {
         OrbmentModule.getInstance().requestSynth();
      }
      
      public function refresh() : void
      {
         var _loc2_:int = 0;
         var _loc1_:OneOrbmentSynth = null;
         var _loc5_:Object = null;
         var _loc6_:OneOrbmentStone = null;
         if(OrbmentModule.getInstance().panelData.currentShowType != 1)
         {
            this.m_content.visible = false;
            return;
         }
         if(OrbmentModule.getInstance().hasAnimation && OrbmentModule.getInstance().animationType == 0)
         {
            _loc2_ = OrbmentModule.getInstance().animationCount;
            if(_loc2_ > 0)
            {
               if(OrbmentModule.getInstance().panelData.nowSynthId == 0)
               {
                  this.m_mcSchedule.gotoAndStop(int(_loc2_ / 10));
               }
               else if(_loc2_ < 900)
               {
                  this.m_mcSchedule.gotoAndStop(int(_loc2_ / 10));
               }
               else
               {
                  this.m_mcSchedule.gotoAndStop(90 + int((_loc2_ - 900) / 200));
               }
               this.m_btnSynth.enabled = false;
               return;
            }
         }
         if(OrbmentModule.getInstance().panelData.synthKind == 0)
         {
            this.m_stoneKindBar.resetSelectedButton();
         }
         this.m_mcSchedule.gotoAndStop(1);
         if(OrbmentModule.getInstance().panelData.synthSelected == 0 || OrbmentModule.getInstance().checkCanSynth(OrbmentModule.getInstance().panelData.synthSelected) != 0)
         {
            this.m_btnSynth.enabled = false;
         }
         else
         {
            this.m_btnSynth.enabled = true;
         }
         this.m_content.visible = true;
         var _loc3_:int = OrbmentModule.getInstance().panelData.currentSynthPage;
         this.m_textPage.text = _loc3_ + "/" + OrbmentModule.getInstance().panelData.synthMaxPage;
         var _loc4_:int = 0;
         _loc4_ = 0;
         while(_loc4_ < m_mcStoneVec.length)
         {
            _loc1_ = OrbmentConfig.getInstance().getOrbmentSynthByIndex((_loc3_ - 1) * m_mcStoneVec.length + _loc4_,OrbmentModule.getInstance().panelData.synthKind);
            if(_loc1_)
            {
               this.m_mcStoneVec[_loc4_].resetData(_loc1_.id,_loc1_.stone[0].id,_loc1_.stone[0].count);
            }
            else
            {
               this.m_mcStoneVec[_loc4_].visible = false;
            }
            _loc4_++;
         }
         _loc1_ = OrbmentConfig.getInstance().getOrbmentSynthById(OrbmentModule.getInstance().panelData.synthSelected);
         if(_loc1_)
         {
            _loc4_ = 0;
            for each(_loc5_ in _loc1_.sepithCost)
            {
               this.m_mcSepithCountVec[_loc4_].resetData(_loc5_.id,_loc5_.count);
               _loc4_++;
            }
            for each(_loc5_ in _loc1_.moneyCost)
            {
               this.m_mcSepithCountVec[_loc4_].resetData(_loc5_.id,_loc5_.count);
               _loc4_++;
            }
            _loc4_;
            while(_loc4_ < this.m_mcSepithCountVec.length)
            {
               this.m_mcSepithCountVec[_loc4_].visible = false;
               _loc4_++;
            }
            _loc6_ = OrbmentConfig.getInstance().getStoneById(_loc1_.stone[0].id);
            if(_loc6_)
            {
               m_stoneInfo.resetData(_loc6_);
               m_mcMessage.visible = false;
            }
            else
            {
               m_stoneInfo.resetData(null);
               m_mcMessage.visible = true;
            }
         }
         else
         {
            _loc4_ = 0;
            while(_loc4_ < 8)
            {
               this.m_mcSepithCountVec[_loc4_].visible = true;
               this.m_mcSepithCountVec[_loc4_].resetData(COST_COUNT[_loc4_],0);
               _loc4_++;
            }
            m_stoneInfo.resetData(null);
            m_mcMessage.visible = true;
         }
      }
      
      private function onBuy(param1:MouseEvent) : void
      {
         MallOrbmentControl.getInstance().openPanel();
      }
   }
}

