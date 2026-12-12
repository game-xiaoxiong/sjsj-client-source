package ui.profile
{
   import control.tip.ITipable;
   import control.tip.TipControl;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import flash.text.TextField;
   import ui.base.FProgressBar;
   import ui.base.UIFactory;
   import ui.profile.base.AbsPKPeerlessPass;
   import utils.ColorTool;
   import utils.TextFieldUtil;
   
   public class MeHPMPView extends Sprite implements ITipable
   {
      
      private var m_HPBar:HpProgressBar;
      
      private var m_HPtext:TextField;
      
      private var m_MPBar:FProgressBar;
      
      private var m_MPtext:TextField;
      
      private var m_GhostMode:Boolean;
      
      private var m_iMpMode:int;
      
      private var m_superEvolutionType:int;
      
      private var m_superEvolutionTypeLast:int;
      
      private var m_PeerlessPass:AbsPKPeerlessPass;
      
      public function MeHPMPView()
      {
         super();
         this.initBackground();
         addEventListener("mouseOver",this.mouseOverHandler);
         addEventListener("mouseOut",this.mouseOutHandler);
      }
      
      public function destroy() : void
      {
         removeEventListener("mouseOver",this.mouseOverHandler);
         removeEventListener("mouseOut",this.mouseOutHandler);
         this.m_HPBar = null;
         this.m_MPBar = null;
         this.m_PeerlessPass = null;
      }
      
      public function setGhostMode(param1:Boolean) : void
      {
         if(m_GhostMode != param1)
         {
            m_GhostMode = param1;
            if(param1)
            {
               this.m_HPtext.visible = false;
               this.m_MPtext.visible = false;
               this.filters = ColorTool.FILTER_GREY_COLOR;
            }
            else
            {
               this.m_HPtext.visible = true;
               this.m_MPtext.visible = true;
               this.filters = null;
            }
         }
      }
      
      private function mouseOverHandler(param1:MouseEvent) : void
      {
         TipControl.getInstance().showTip(this);
      }
      
      private function mouseOutHandler(param1:MouseEvent) : void
      {
         TipControl.getInstance().hideTip();
      }
      
      public function setHP(param1:int, param2:int) : void
      {
         this.m_HPBar.maxValue = param2;
         if(param1 != this.m_HPBar.nowValue)
         {
            this.m_HPBar.minusHp = param1;
         }
         this.m_HPtext.text = param1 + " / " + param2;
      }
      
      public function setMP(param1:int, param2:int) : void
      {
         if(param1 > param2)
         {
            param1 = param2;
         }
         this.m_MPBar.maxValue = param2;
         this.m_MPBar.nowValue = param1;
         this.m_MPtext.text = param1 + " / " + param2;
      }
      
      public function setGMP(param1:int, param2:int) : void
      {
         if(this.m_PeerlessPass == null)
         {
            return;
         }
         if(param1 > param2)
         {
            param1 = param2;
         }
         this.m_PeerlessPass.setNowValue(param1);
      }
      
      public function setGMPVisable(param1:Boolean) : void
      {
         if(this.m_PeerlessPass == null)
         {
            return;
         }
         this.m_PeerlessPass.setGMPVisable(param1);
      }
      
      public function set MpMode(param1:int) : void
      {
         if(m_iMpMode == param1 && m_superEvolutionTypeLast == m_superEvolutionType)
         {
            return;
         }
         removeChild(this.m_MPBar);
         removeChild(this.m_MPtext);
         switch(param1)
         {
            case 0:
               this.m_MPBar.bar = UIFactory.getBitmap("SJ_Instance_MeMp");
               break;
            case 1:
            case 2:
               this.m_MPBar.bar = UIFactory.getBitmap("SJ_Instance_MeHp");
               break;
            case 3:
               if(m_superEvolutionType == 1)
               {
                  this.m_MPBar.bar = UIFactory.getBitmap("SJ_Instance_Me_3_1");
                  break;
               }
               if(m_superEvolutionType == 2)
               {
                  this.m_MPBar.bar = UIFactory.getBitmap("SJ_Instance_Me_3_2");
                  break;
               }
               this.m_MPBar.bar = UIFactory.getBitmap("SJ_Instance_MeMp");
         }
         addChild(this.m_MPBar);
         addChild(this.m_MPtext);
         m_iMpMode = param1;
      }
      
      private function initBackground() : void
      {
         var _loc3_:Bitmap = UIFactory.getBitmap("SJ_Instance_MeHp");
         var _loc1_:Bitmap = UIFactory.getBitmap("SJ_Instance_MeHpMp_FRAME");
         var _loc2_:Bitmap = UIFactory.getBitmap("SJ_Instance_MeMp");
         var _loc4_:Bitmap = UIFactory.getBitmap("SJ_Instance_MeHpMp_FRAME");
         this.m_HPBar = new HpProgressBar();
         this.m_HPBar.barFrame = _loc1_;
         this.m_HPBar.setBar(_loc3_);
         this.m_HPBar.x = 55;
         this.m_HPBar.y = 17;
         this.m_MPBar = new FProgressBar();
         this.m_MPBar.barFrame = _loc4_;
         this.m_MPBar.bar = _loc2_;
         this.m_MPBar.x = 407;
         this.m_MPBar.y = this.m_HPBar.y;
         this.m_HPtext = TextFieldUtil.getCenterTextField(16777215);
         this.m_MPtext = TextFieldUtil.getCenterTextField(16777215);
         this.m_PeerlessPass = new AbsPKPeerlessPass();
         this.m_PeerlessPass.setGMPVisable(false);
         addChild(this.m_PeerlessPass);
         addChild(this.m_HPBar);
         addChild(this.m_MPBar);
         addChild(this.m_HPtext);
         addChild(this.m_MPtext);
         this.m_HPtext.x = this.m_HPBar.x + this.m_HPBar.width / 2;
         this.m_MPtext.x = this.m_MPBar.x + this.m_MPBar.width / 2;
         this.m_HPtext.y = this.m_HPBar.y;
         this.m_MPtext.y = this.m_HPtext.y;
         this.m_PeerlessPass.x = this.m_MPBar.x + 2;
         this.m_PeerlessPass.y = this.m_MPBar.y - 15;
         mouseChildren = false;
         mouseEnabled = false;
      }
      
      public function set superEvolutionType(param1:int) : void
      {
         m_superEvolutionTypeLast = m_superEvolutionType;
         m_superEvolutionType = param1;
      }
      
      public function get tipWidth() : int
      {
         return 0;
      }
      
      public function get textXY() : Point
      {
         return new Point(10,2);
      }
      
      public function get tipContent() : String
      {
         if(m_GhostMode)
         {
            return "无法战斗";
         }
         return "HP：" + this.m_HPBar.nowValue + " / " + this.m_HPBar.maxValue + "\n" + "MP：" + this.m_MPBar.nowValue + " / " + this.m_MPBar.maxValue;
      }
      
      public function get tipImgs() : Array
      {
         return null;
      }
      
      public function get target() : DisplayObject
      {
         return this;
      }
      
      public function get direction() : int
      {
         return 0;
      }
      
      public function get delay() : int
      {
         return 300;
      }
      
      public function get isDynamic() : Boolean
      {
         return false;
      }
      
      public function refresh(param1:int) : void
      {
      }
      
      public function get tipType() : int
      {
         return 0;
      }
   }
}

