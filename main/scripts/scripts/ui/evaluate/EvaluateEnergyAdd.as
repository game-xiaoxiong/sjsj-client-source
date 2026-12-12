package ui.evaluate
{
   import animation.ITween;
   import cfg.Global;
   import control.TweenControl;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.text.TextField;
   import uiComponent.text.F_label;
   import wx.core.UIComponent;
   
   public class EvaluateEnergyAdd extends UIComponent implements ITween
   {
      
      private var m_content:MovieClip;
      
      private var m_textPassEnergy:F_label;
      
      private var m_textEvaluateEnergy:F_label;
      
      private var m_textTeamEnergy:F_label;
      
      private var m_textTotalEnergy:F_label;
      
      private var m_valueArr:Array;
      
      private var m_totalEnergy:int;
      
      private var m_speed:int;
      
      private var m_time:int;
      
      private var m_mcTeamAdd:MovieClip;
      
      private var m_mcTeamEnergyTitle:MovieClip;
      
      private var m_mcTotalEnergyEquel:MovieClip;
      
      private var m_mcTotalEnergyTitle:MovieClip;
      
      private var m_isTeamEnergyShow:Boolean;
      
      private var m_origionX:int;
      
      private var m_distance1:int;
      
      private var m_distance2:int;
      
      public function EvaluateEnergyAdd()
      {
         super();
         this.initName();
         this.m_content.x = -292;
         this.m_content.y = -132;
         m_isTeamEnergyShow = true;
         this.addChild(this.m_content);
      }
      
      private function getData() : void
      {
         var _loc1_:int = EvaluateControl.getInstance().data.passEnergy;
         var _loc3_:int = EvaluateControl.getInstance().data.evaluateEnergy;
         var _loc2_:int = EvaluateControl.getInstance().data.teamEnergy;
         this.m_totalEnergy = _loc1_ + _loc3_ + _loc2_;
         this.m_valueArr = [_loc1_,_loc3_,_loc2_];
         this.m_speed = EvaluateData.speedArr[5];
      }
      
      public function set showTeamEnergy(param1:Boolean) : void
      {
         var _loc2_:int = 0;
         if(m_isTeamEnergyShow != param1)
         {
            m_isTeamEnergyShow = param1;
            if(m_isTeamEnergyShow)
            {
               this.m_mcTeamAdd.visible = true;
               this.m_mcTeamEnergyTitle.visible = true;
               this.m_textTeamEnergy.visible = true;
               this.m_mcTotalEnergyEquel.x = this.m_origionX;
               this.m_mcTotalEnergyTitle.x = this.m_origionX + m_distance1;
               this.m_textTotalEnergy.x = this.m_origionX + m_distance2;
            }
            else
            {
               this.m_mcTeamAdd.visible = false;
               this.m_mcTeamEnergyTitle.visible = false;
               this.m_textTeamEnergy.visible = false;
               _loc2_ = this.m_textTeamEnergy.x - this.m_textEvaluateEnergy.x;
               this.m_mcTotalEnergyEquel.x = this.m_origionX - _loc2_;
               this.m_mcTotalEnergyTitle.x = this.m_origionX - _loc2_ + m_distance1;
               this.m_textTotalEnergy.x = this.m_origionX - _loc2_ + m_distance2;
            }
         }
      }
      
      public function playValue() : void
      {
         this.getData();
         if(this.m_totalEnergy > this.m_speed)
         {
            this.m_speed = this.m_totalEnergy;
         }
         TweenControl.getInstance().addTween(this);
         m_time = 0;
         this.showValue(0);
      }
      
      public function get complete() : Boolean
      {
         return false;
      }
      
      override public function destroy() : void
      {
         super.destroy();
         TweenControl.getInstance().removeTween(this);
      }
      
      public function refresh(param1:int) : void
      {
         this.m_time += param1;
         var _loc2_:int = this.m_time * this.m_speed / 1000;
         if(_loc2_ >= this.m_totalEnergy)
         {
            TweenControl.getInstance().removeTween(this);
            _loc2_ = this.m_totalEnergy;
            this.dispatchEvent(new Event("complete"));
         }
         this.showValue(_loc2_);
      }
      
      private function initName() : void
      {
         m_content = Global.g_ResourcesManager.getResForDisObj("Fla_EvaluateEnergyAdd") as MovieClip;
         m_textPassEnergy = new F_label(m_content["fla_textPassEnergy"] as TextField);
         m_textEvaluateEnergy = new F_label(m_content["fla_textEvaluateEnergy"] as TextField);
         m_textTeamEnergy = new F_label(m_content["fla_textTeamEnergy"] as TextField);
         m_textTotalEnergy = new F_label(m_content["fla_textTotalEnergy"] as TextField);
         m_mcTeamAdd = m_content["fla_mcTeamAdd"] as MovieClip;
         m_mcTeamEnergyTitle = m_content["fla_mcTeamEnergyTitle"] as MovieClip;
         m_mcTotalEnergyEquel = m_content["fla_mcTotalEnergyEquel"] as MovieClip;
         m_mcTotalEnergyTitle = m_content["fla_mcTotalEnergyTitle"] as MovieClip;
         m_origionX = m_mcTotalEnergyEquel.x;
         m_distance1 = this.m_mcTotalEnergyTitle.x - this.m_mcTotalEnergyEquel.x;
         m_distance2 = this.m_textTotalEnergy.x - this.m_mcTotalEnergyEquel.x;
      }
      
      public function showValue(param1:int) : void
      {
         var _loc2_:int = param1;
         this.m_textTotalEnergy.text = param1.toString();
         this.m_textPassEnergy.text = "0";
         this.m_textEvaluateEnergy.text = "0";
         this.m_textTeamEnergy.text = "0";
         if(_loc2_ > this.m_valueArr[0])
         {
            _loc2_ -= this.m_valueArr[0];
            this.m_textPassEnergy.text = this.m_valueArr[0].toString();
            if(_loc2_ > this.m_valueArr[1])
            {
               _loc2_ -= this.m_valueArr[1];
               this.m_textEvaluateEnergy.text = this.m_valueArr[1].toString();
               if(_loc2_ > this.m_valueArr[2])
               {
                  _loc2_ -= this.m_valueArr[2];
                  this.m_textTeamEnergy.text = this.m_valueArr[2].toString();
                  return;
               }
               this.m_textTeamEnergy.text = _loc2_.toString();
               return;
            }
            this.m_textEvaluateEnergy.text = _loc2_.toString();
            return;
         }
         this.m_textPassEnergy.text = _loc2_.toString();
      }
      
      public function toEnd() : void
      {
         this.getData();
         this.showValue(this.m_totalEnergy);
         TweenControl.getInstance().removeTween(this);
      }
   }
}

