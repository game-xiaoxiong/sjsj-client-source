package ui.newGuide.panel
{
   import cfg.Global;
   import event.LocalEvent;
   import flash.display.MovieClip;
   import flash.display.SimpleButton;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import net.protocol.game.Send;
   import uiComponent.button.F_button;
   import wx.core.UIComponent;
   
   public class GuideSoulSelectView extends UIComponent
   {
      
      private const m_soulIdArr:Array = [10020,10126,10038];
      
      private var m_skillAnimationVec:Vector.<GuideSoulSkillAnimation>;
      
      private var m_selectedSoulIndex:int;
      
      private var m_content:MovieClip;
      
      private var m_btnConfirm:F_button;
      
      private var m_bigMapVec:Vector.<MovieClip>;
      
      private var m_mcSoulAnimationHolder:MovieClip;
      
      private var m_soulMoveItemVec:Vector.<GuideSoulMoveItem>;
      
      public function GuideSoulSelectView()
      {
         var _loc1_:int = 0;
         super();
         initName();
         this.hasMask = true;
         initListener();
         initAnimation();
         m_selectedSoulIndex = -1;
         var _loc2_:int = Math.random() * 3;
         this.selectedSoul = _loc2_;
         var _loc3_:Boolean = false;
         _loc1_ = 0;
         while(_loc1_ < 3)
         {
            if(_loc1_ != _loc2_)
            {
               if(!_loc3_)
               {
                  this.m_soulMoveItemVec[_loc1_].toLeft();
                  _loc3_ = true;
               }
               else
               {
                  this.m_soulMoveItemVec[_loc1_].toRight();
               }
            }
            _loc1_++;
         }
         this.closeByEsc = false;
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_SoulSelectPanel_Mc") as MovieClip;
         m_btnConfirm = new F_button(m_content["fla_btnConfirm"] as SimpleButton);
         m_soulMoveItemVec = new Vector.<GuideSoulMoveItem>();
         m_soulMoveItemVec.push(new GuideSoulMoveItem(m_content["fla_mcSoulChangeAnimationZhangbao"] as MovieClip,1));
         m_soulMoveItemVec.push(new GuideSoulMoveItem(m_content["fla_mcSoulChangeAnimationSunshangxiang"] as MovieClip,2));
         m_soulMoveItemVec.push(new GuideSoulMoveItem(m_content["fla_mcSoulChangeAnimationLuxun"] as MovieClip,3));
         m_bigMapVec = new Vector.<MovieClip>();
         m_bigMapVec.push(m_content["fla_mcSoulShowAnimationZhangbao"] as MovieClip);
         m_bigMapVec.push(m_content["fla_mcSoulShowAnimationSunshangxiang"] as MovieClip);
         m_bigMapVec.push(m_content["fla_mcSoulShowAnimationLuxun"] as MovieClip);
         m_bigMapVec[0].visible = false;
         m_bigMapVec[1].visible = false;
         m_bigMapVec[2].visible = false;
         m_bigMapVec[0].stop();
         m_bigMapVec[1].stop();
         m_bigMapVec[2].stop();
         m_mcSoulAnimationHolder = m_content["fla_mcSoulAnimationHolder"] as MovieClip;
         this.addChild(this.m_content);
      }
      
      private function initListener() : void
      {
         Global.g_LocalEvents.addEventListener("GUIDE_SOUL_SELECT_SELECT_SOUL",onSoulClick);
         this.m_btnConfirm.addEventListener("click",onClickConfirm);
      }
      
      private function onSoulClick(param1:LocalEvent) : void
      {
         var _loc2_:int = int(param1.Parameter);
         var _loc4_:int = this.m_selectedSoulIndex + 1;
         var _loc3_:int = this.m_soulMoveItemVec[_loc2_ - 1].state;
         if(_loc3_ == 1)
         {
            this.m_soulMoveItemVec[_loc4_ - 1].toLeft();
         }
         else
         {
            if(_loc3_ != 2)
            {
               throw new Error("点击武魂时被点击的不是左右两边的");
            }
            this.m_soulMoveItemVec[_loc4_ - 1].toRight();
         }
         this.m_soulMoveItemVec[_loc2_ - 1].toMiddle();
         this.selectedSoul = _loc2_ - 1;
      }
      
      private function onClickConfirm(param1:MouseEvent) : void
      {
         Send.guideSoulSelect(m_soulIdArr[this.m_selectedSoulIndex]);
         this.dispatchEvent(new Event("complete"));
      }
      
      private function set selectedSoul(param1:int) : void
      {
         if(this.m_selectedSoulIndex != param1)
         {
            if(this.m_selectedSoulIndex >= 0 && this.m_selectedSoulIndex < 3)
            {
               this.m_skillAnimationVec[this.m_selectedSoulIndex].end();
               m_bigMapVec[this.m_selectedSoulIndex].visible = false;
               if(this.m_skillAnimationVec[this.m_selectedSoulIndex].parent)
               {
                  this.m_skillAnimationVec[this.m_selectedSoulIndex].parent.removeChild(this.m_skillAnimationVec[this.m_selectedSoulIndex]);
               }
            }
            this.m_selectedSoulIndex = param1;
            this.m_mcSoulAnimationHolder.addChild(this.m_skillAnimationVec[this.m_selectedSoulIndex]);
            this.m_skillAnimationVec[this.m_selectedSoulIndex].start();
            m_bigMapVec[this.m_selectedSoulIndex].visible = true;
            m_bigMapVec[this.m_selectedSoulIndex].gotoAndPlay(1);
         }
      }
      
      private function initAnimation() : void
      {
         var _loc4_:Vector.<GuideSkillItem> = undefined;
         var _loc3_:* = null;
         var _loc1_:GuideSkillItem = null;
         var _loc2_:Vector.<GuideFlyItem> = undefined;
         m_skillAnimationVec = new Vector.<GuideSoulSkillAnimation>();
         _loc4_ = new Vector.<GuideSkillItem>();
         _loc4_.push(new GuideSkillItem(2,1,100,1));
         _loc4_.push(new GuideSkillItem(4,10200101,400,1));
         _loc4_.push(new GuideSkillItem(4,102001012,400,1));
         _loc4_.push(new GuideSkillItem(4,102001013,400,1));
         _loc4_.push(new GuideSkillItem(1,102001014,0,1));
         _loc4_.push(new GuideSkillItem(2,1,100,1));
         _loc1_ = new GuideSkillItem();
         _loc1_.setSkillData(10200201,1);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(10200201,1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc4_.push(new GuideSkillItem(2,1,100,1));
         _loc1_ = new GuideSkillItem();
         _loc1_.setSkillData(20690501,-1);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(20690501,-1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc4_.push(new GuideSkillItem(4,206905012,400,-1));
         _loc4_.push(new GuideSkillItem(1,206905013,0,-1));
         _loc4_.push(new GuideSkillItem(2,1,100,-1));
         _loc1_ = new GuideSkillItem();
         _loc1_.setSkillData(20690201,-1);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(20690201,-1,true,0,0,0,0));
         _loc2_.push(new GuideFlyItem(206902012,-1,true,0,0,0,0));
         _loc2_.push(new GuideFlyItem(206902013,-1,true,0,0,0,0));
         _loc2_.push(new GuideFlyItem(206902014,-1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc4_.push(new GuideSkillItem(2,1,100,-1));
         _loc4_.push(new GuideSkillItem(3,3,5000,-1,150));
         _loc4_.push(new GuideSkillItem(2,1,100,-1));
         _loc1_ = new GuideSkillItem();
         _loc1_.setSkillData(20690101,-1);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(20690101,-1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc4_.push(new GuideSkillItem(2,1,100,-1));
         _loc4_.push(new GuideSkillItem(3,3,5000,-1,0));
         m_skillAnimationVec.push(new GuideSoulSkillAnimation(m_soulIdArr[0],_loc4_));
         _loc4_ = new Vector.<GuideSkillItem>();
         _loc4_.push(new GuideSkillItem(2,1,100,1,0,0));
         _loc1_ = new GuideSkillItem();
         _loc1_.setNormalAttackData(10390101,1,400);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(10390101,1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc1_ = new GuideSkillItem();
         _loc1_.setNormalAttackData(103901012,1,400);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(10390101,1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc1_ = new GuideSkillItem();
         _loc1_.setSkillData(103901013,1);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(103901011,1,true,0,0,0,0));
         _loc2_.push(new GuideFlyItem(103901012,1,true,0,0,0,0));
         _loc2_.push(new GuideFlyItem(103901013,1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc4_.push(new GuideSkillItem(2,1,100,1,0,0));
         _loc1_ = new GuideSkillItem();
         _loc1_.setSkillData(20370501,1);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(203705011,1,true,0,0,0,0));
         _loc2_.push(new GuideFlyItem(203705012,1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc4_.push(new GuideSkillItem(2,1,100,1,0,0));
         _loc4_.push(new GuideSkillItem(3,3,5000,1,200,0));
         _loc1_ = new GuideSkillItem();
         _loc1_.setNormalAttackData(10390101,1,400);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(10390101,1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc1_ = new GuideSkillItem();
         _loc1_.setSkillData(103901012,1);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(10390101,1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc4_.push(new GuideSkillItem(2,1,100,1,0,0));
         _loc4_.push(new GuideSkillItem(3,3,5000,1,320,0));
         _loc4_.push(new GuideSkillItem(2,1,100,-1,0,0));
         _loc1_ = new GuideSkillItem();
         _loc1_.setSkillData(20370401,-1);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(20370401,-1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc4_.push(new GuideSkillItem(2,1,100,-1,0,0));
         _loc4_.push(new GuideSkillItem(3,3,5000,-1,300,0));
         _loc4_.push(new GuideSkillItem(1,20370301,0,-1,0,0));
         _loc4_.push(new GuideSkillItem(2,1,100,-1,0,0));
         _loc4_.push(new GuideSkillItem(3,3,5000,-1,240,0));
         _loc1_ = new GuideSkillItem();
         _loc1_.setSkillData(20370101,-1);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(203701011,-1,true,0,0,0,0));
         _loc2_.push(new GuideFlyItem(203701012,-1,true,0,0,0,0));
         _loc2_.push(new GuideFlyItem(203701013,-1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc4_.push(new GuideSkillItem(3,3,5000,-1,0,0));
         m_skillAnimationVec.push(new GuideSoulSkillAnimation(m_soulIdArr[1],_loc4_));
         _loc4_ = new Vector.<GuideSkillItem>();
         _loc4_.push(new GuideSkillItem(2,1,100,1,0,0));
         _loc4_.push(new GuideSkillItem(4,10380101,400,1));
         _loc4_.push(new GuideSkillItem(4,103801012,400,1));
         _loc4_.push(new GuideSkillItem(4,103801013,400,1));
         _loc4_.push(new GuideSkillItem(1,103801014,0,1));
         _loc4_.push(new GuideSkillItem(2,1,100,1,0,0));
         _loc4_.push(new GuideSkillItem(1,10380201,0,1));
         _loc4_.push(new GuideSkillItem(2,1,100,1,0,0));
         _loc4_.push(new GuideSkillItem(3,3,5000,1,360,0));
         _loc1_ = new GuideSkillItem();
         _loc1_.setSkillData(20330301,-1);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(20330301,-1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc4_.push(new GuideSkillItem(2,1,100,1,0,0));
         _loc4_.push(new GuideSkillItem(4,20330401,400,-1));
         _loc4_.push(new GuideSkillItem(4,203304012,400,-1));
         _loc4_.push(new GuideSkillItem(1,203304013,0,-1));
         _loc1_ = new GuideSkillItem();
         _loc1_.setSkillData(20330501,-1);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(20330501,-1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc4_.push(new GuideSkillItem(2,1,100,-1,0,0));
         _loc1_ = new GuideSkillItem();
         _loc1_.setSkillData(20330101,1);
         _loc2_ = new Vector.<GuideFlyItem>();
         _loc2_.push(new GuideFlyItem(20330101,-1,true,0,0,0,0));
         _loc2_.push(new GuideFlyItem(203301012,-1,true,0,0,0,0));
         _loc1_.setFlyItemVec(_loc2_);
         _loc4_.push(_loc1_);
         _loc4_.push(new GuideSkillItem(2,1,100,-1,0,0));
         _loc4_.push(new GuideSkillItem(3,3,5000,-1,0,0));
         m_skillAnimationVec.push(new GuideSoulSkillAnimation(m_soulIdArr[2],_loc4_));
      }
      
      override public function show() : void
      {
         super.show();
         this.m_skillAnimationVec[this.m_selectedSoulIndex].start();
      }
      
      override public function hide() : void
      {
         super.hide();
         this.m_skillAnimationVec[this.m_selectedSoulIndex].end();
      }
   }
}

